import pandas as pd
import mysql.connector
from mysql.connector import Error

def insert_merge_corpus_from_csv(csv_path):
    df = pd.read_csv(csv_path)

    # Kết nối tới database
    conn = mysql.connector.connect(
        host='127.0.0.1',
        database='kltn',
        user='root',
        password='110103'
    )
    try:
        table = 'price_stock'
        cursor = conn.cursor()

        # Thiết lập câu lệnh insert
        insert_sql = f"""
            INSERT INTO {table} 
            (time, open, high, low, close, volume, year, month, day, merge_corpus)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        """

        records = [
            (
                row['time'],
                float(row['open']),
                float(row['high']),
                float(row['low']),
                float(row['close']),
                int(row['volume']),
                int(row['year']),
                int(row['month']),
                int(row['day']),
                row['merge_corpus'] if pd.notnull(row['merge_corpus']) else None
            )
            for _, row in df.iterrows()
        ]

        cursor.executemany(insert_sql, records)
        conn.commit()
        print(f"Đã chèn toàn bộ {len(records)} dòng vào bảng {table}.")
    except ImportError as e:
        print(f"Lỗi ImportError khi chèn dữ liệu vào database: {e}")
    except Error as e:
        print(f"Lỗi khi chèn dữ liệu vào database: {e}")
    finally:
        conn.close()

# Gọi hàm để chèn dữ liệu
csv_path = 'stage_4_data/total.csv'
insert_merge_corpus_from_csv(csv_path)