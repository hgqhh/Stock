import urllib3
import certifi
from bs4 import BeautifulSoup
import pickle
import time
import json
import os

def url_extract(
        url:str,
        key:int,
        user_agent = 'Mozilla/5.0 (Windows NT 10.0; rv:11.0) Gecko/20100101',
        host = 'cafef.vn',
        referer = 'https://cafef.vn/thi-truong-chung-khoan.chn',
        connection = 'keep-alive'
        ):

    http = urllib3.PoolManager(
        cert_reqs='CERT_REQUIRED',
        ca_certs=certifi.where(),
        retries=urllib3.Retry(total=3, backoff_factor=0.5, status_forcelist=[429, 500, 502, 503, 504]),
        timeout=urllib3.Timeout(connect=5.0, read=15.0)
    )

    try:
        reponse = http.request(
            method= "GET", 
            url= 'https://cafef.vn' + url, 
            headers={
                'User-Agent': user_agent,
                'Host': host,
                'Referer': referer,
                'Connection': connection
            }
        )
    except Exception as e:
        print(f"❌ Lỗi kết nối với {url}: {e}")
        return None

    if reponse.status == 200:
        soup = BeautifulSoup(reponse.data, 'html.parser')
        return {
            'key': key,
            'url': 'https://cafef.vn' + url,
            'page_data': str(soup)
        }
    else:
        print(f"⚠️  Request thất bại [{reponse.status}] cho URL: {url}")
        return None


if __name__ == '__main__':
    # Đọc dữ liệu links
    with open('stage_2_data/links.json', 'r') as fp:
        stage2_data = json.load(fp)

    total_links = len(stage2_data)
    step = 1000

    print("=" * 80)
    print(f"🚀 Bắt đầu Stage 3: Crawl chi tiết bài viết Cafef.vn")
    print(f"📊 Tổng số link: {total_links} | Mỗi batch: {step} link")
    print("=" * 80)

    os.makedirs("stage_3_data", exist_ok=True)

    for i in range(0, total_links, step):
        output_path = f'stage_3_data/page_data_{i}.json'

        # Nếu file đã tồn tại → bỏ qua (tránh ghi đè)
        if os.path.exists(output_path):
            print(f"⏭️  Bỏ qua batch {i}-{i+step-1} (đã có {output_path})")
            continue

        print(f"\n🟢 Bắt đầu batch {i} → {min(i+step, total_links)-1}")

        ids = range(i, min(i + step, total_links))
        stage3_data = []

        for count, ith in enumerate(ids, start=1):
            try:
                link = stage2_data[ith]['link']
                key = stage2_data[ith]['key']

                print(f"   🔹 [{count}/{len(ids)}] Đang crawl: {link}")
                out_dict = url_extract(url=link, key=key)

                if out_dict is not None:
                    stage3_data.append(out_dict)
                else:
                    print(f"   ⚠️  Không có dữ liệu tại {link}")

                time.sleep(1.5)
            except Exception as e:
                print(f"   ❌ Lỗi không xác định ở index {ith}: {e}")
                continue

        # Ghi file sau khi xong batch
        with open(output_path, 'w', encoding='utf-8') as fp:
            json.dump(stage3_data, fp, indent=4, ensure_ascii=False)

        print(f"✅ Đã lưu xong batch {i} → {min(i+step, total_links)-1} vào {output_path}")
        print(f"📦 Số bài viết trong batch: {len(stage3_data)}\n")
        print("-" * 80)

    print("\n🎉 Hoàn tất Stage 3: Crawl chi tiết bài viết Cafef.vn!")
