# stage4.py
import os
import re
import glob
import json
from datetime import datetime
from collections import defaultdict
from typing import Dict, Union

from bs4 import BeautifulSoup
import pandas as pd
from vnstock3 import Vnstock
from tqdm import tqdm


class NonmatchException(Exception):
    def __init__(self, message: str):
        self.message = message
    def __str__(self):
        return str(self.message)


def pre_processing_page_data(page_data: str, url: str) -> Dict[str, Union[int, str]]:
    """
    - Parse HTML chi tiết bài viết
    - Lấy ngày đăng, title
    - Cắt main corpus
    - Chỉ giữ bài có từ khóa ACB (regex r'\bACB\b')
    """
    soup = BeautifulSoup(page_data, 'html.parser')

    # --- publish date ---
    pdate_el = soup.find("span", attrs={"class": "pdate", "data-role": "publishdate"})
    if not pdate_el or not pdate_el.text.strip():
        raise NonmatchException("missing publish date")
    # ví dụ "14-10-2025 - 09:23"
    publish_data = pdate_el.text.split(' - ')[0].strip()
    try:
        publish_dt = datetime.strptime(publish_data, "%d-%m-%Y")
    except ValueError:
        raise NonmatchException(f"publish date not parsable: {publish_data}")

    # --- title ---
    title_el = soup.find("h1", attrs={"class": "title", "data-role": "title"})
    if not title_el or not title_el.text.strip():
        raise NonmatchException("missing title")
    title = title_el.text.strip()

    # --- corpus ---
    lines = [ln.strip() for ln in soup.get_text("\n").split("\n") if ln.strip()]
    # tìm vị trí title trong lines
    title_idxs = [i for i, line in enumerate(lines) if line == title]
    if not title_idxs:
        raise NonmatchException("title not found in text lines")
    title_idx = title_idxs[-1]

    # tìm mốc kết thúc “Lấy link!” (nếu không có, lấy đến hết)
    end_idxs = [i for i, line in enumerate(lines) if line == "Lấy link!"]
    end_idx = end_idxs[-1] if end_idxs else len(lines)

    # tránh âm / out of bound
    start = min(max(title_idx + 1, 0), len(lines))
    stop = min(max(end_idx - 4, start), len(lines))
    main_corpus = "\n".join(lines[start:stop]).strip()

    # --- FILTER: chỉ giữ bài có từ khóa ACB ---
    # regex match nguyên từ ACB
    if re.search(r"\bACB\b", main_corpus):
        return {
            "url": url,
            "day": publish_dt.day,
            "month": publish_dt.month,
            "year": publish_dt.year,
            "corpus": main_corpus
        }
    else:
        raise NonmatchException("no ACB keyword")


class PostProcessing:
    """
    - Đọc stage_4_data/page_data_*.json (kết quả pre-processing)
    - Nhóm corpus theo (year, month, day)
    - Tải giá ACB (1D) qua vnstock3 và align corpus theo ngày
    """
    def __init__(self):
        # gom dữ liệu đã được pre-process (chỉ ACB) từ stage_4_data
        total_data = []
        files = sorted(glob.glob("stage_4_data/page_data_*.json"))
        print(f"📥 PostProcessing: tìm thấy {len(files)} file pre-processed trong stage_4_data/")
        for jf in files:
            with open(jf, "r", encoding="utf-8") as fp:
                chunk = json.load(fp)
                total_data.extend(chunk)
        print(f"📦 Tổng số item (bài đã lọc ACB) đọc được: {len(total_data)}")

        self.grouped_data = defaultdict(list)
        for item in total_data:
            date_key = (item["year"], item["month"], item["day"])
            self.grouped_data[date_key].append({"url": item["url"], "corpus": item["corpus"]})

        # tải dữ liệu giá ACB
        self.stock_values = self._post_processing_vnstock()

    def _post_processing_vnstock(self) -> pd.DataFrame:
        print("📈 Đang tải dữ liệu giá ACB từ vnstock3 (TCBS)…")
        acb = Vnstock().stock(symbol="ACB", source="TCBS")
        df = acb.quote.history(
            start="2022-01-01",
            end=str(datetime.now().date()),
            interval="1D"
        )

        print(f"   • Số dòng nhận được: {len(df)}")
        df = df.sort_values(by="time").copy()
        df.drop_duplicates(inplace=True)
        df.reset_index(drop=True, inplace=True)
        print(f"   • Sau drop_duplicates: {len(df)}")

        # Chuẩn cột ngày
        df["time"] = pd.to_datetime(df["time"], errors="coerce")
        df["year"] = df["time"].dt.year
        df["month"] = df["time"].dt.month
        df["day"] = df["time"].dt.day
        return df

    def _get_corpus_for_row(self, row):
        date_key = (int(row.year), int(row.month), int(row.day))
        items = self.grouped_data.get(date_key, [])
        if not items:
            return ""
        # gộp corpus các bài trong ngày thành 1 chuỗi
        return "\n\n".join(it["corpus"] for it in items)

    def align(self) -> pd.DataFrame:
        print("🧩 Đang align corpus theo ngày giao dịch…")
        self.stock_values["merge_corpus"] = self.stock_values.apply(self._get_corpus_for_row, axis=1)
        hits = (self.stock_values["merge_corpus"].str.len() > 0).sum()
        print(f"   • Số ngày có tin ACB ghép được: {hits} / {len(self.stock_values)}")
        return self.stock_values


def main() -> None:
    os.makedirs("stage_4_data", exist_ok=True)

    # =========================
    # PHA 1: PRE-PROCESS (bật chạy)
    # đọc từng batch chi tiết từ stage_3_data/page_data_*.json
    # trích ngày, title, corpus; chỉ giữ bài có ACB; ghi sang stage_4_data/page_data_*.json
    # =========================
    stage3_files = sorted(glob.glob("stage_3_data/*.json"))
    if not stage3_files:
        print("⚠️  Không tìm thấy file trong stage_3_data/*.json — bỏ qua pre-processing.")
    else:
        print(f"🚀 Bắt đầu PRE-PROCESS: phát hiện {len(stage3_files)} batch trong stage_3_data/")
        for json_file in stage3_files:
            file_name = os.path.basename(json_file).replace(".json", "")
            out_path = os.path.join("stage_4_data", f"{file_name}.json")

            # nếu đã có file pre-processed thì bỏ qua để tiết kiệm
            if os.path.exists(out_path):
                print(f"⏭️  Bỏ qua {json_file} (đã có {out_path})")
                continue

            with open(json_file, "r", encoding="utf-8") as fp:
                stage3_data = json.load(fp)

            kept = []
            print(f"🟢 Đang xử lý {json_file} → {len(stage3_data)} bài (lọc ACB)…")
            for page in tqdm(stage3_data, total=len(stage3_data)):
                try:
                    kept.append(
                        pre_processing_page_data(
                            page_data=page["page_data"],
                            url=page["url"]
                        )
                    )
                except (NonmatchException, KeyError, IndexError):
                    # bỏ qua bài không đạt/thiếu field
                    continue

            with open(out_path, "w", encoding="utf-8") as fp:
                json.dump(kept, fp, indent=4, ensure_ascii=False)

            print(f"✅ Ghi xong {out_path} | Giữ lại: {len(kept)} bài có ACB")

    # =========================
    # PHA 2: POST-PROCESS & ALIGN
    # =========================
    print("\n🔧 Bắt đầu POST-PROCESS & ALIGN…")
    engine = PostProcessing()
    result = engine.align()

    out_csv = "stage_4_data/total.csv"
    result.to_csv(out_csv, index=False)
    print(f"💾 Đã lưu: {out_csv}")
    print(f"🎉 Hoàn tất Stage 4. Tổng số dòng giá: {len(result)}")


if __name__ == "__main__":
    main()
