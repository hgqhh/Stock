import pandas as pd
import mysql.connector
from mysql.connector import Error
from vnstock import financial_ratio

def ratio(tickers):
    for ticker in tickers:
        conn = mysql.connector.connect(
            host='127.0.0.1',
            database='kltn',
            user='root',
            password='110103'
        )
        try:
            table = 'ratio'
            cursor = conn.cursor()

            df = financial_ratio(ticker, 'quarterly', True)
            df = df.fillna(0)

            periods = df.columns.tolist()

            print(f"Found {len(periods)} periods for {ticker}")

            for period in periods:

                # Parse định dạng đúng "Q3-2025"
                if "-" in period and period.startswith("Q"):
                    q_str, year_str = period.split('-')
                    quarter = q_str      # Q3
                    year = int(year_str) # 2025
                else:
                    print(f"Cannot parse period {period}, skip.")
                    continue

                col = df[period]

                record = {
                    "range": "quarterly",
                    "ticker": ticker,
                    "quarter": quarter,
                    "yearreport": year,
                    "priceToEarning": col.get("priceToEarning", 0),
                    "priceToBook": col.get("priceToBook", 0),
                    "valueBeforeEbitda": col.get("valueBeforeEbitda", 0),
                    "roe": col.get("roe", 0),
                    "roa": col.get("roa", 0),
                    "daysReceivable": col.get("daysReceivable", 0),
                    "daysInventory": col.get("daysInventory", 0),
                    "daysPayable": col.get("daysPayable", 0),
                    "ebitOnInterest": col.get("ebitOnInterest", 0),
                    "earningPerShare": col.get("earningPerShare", 0),
                    "bookValuePerShare": col.get("bookValuePerShare", 0),
                    "equityOnTotalAsset": col.get("equityOnTotalAsset", 0),
                    "equityOnLiability": col.get("equityOnLiability", 0),
                    "currentPayment": col.get("currentPayment", 0),
                    "quickPayment": col.get("quickPayment", 0),
                    "epsChange": col.get("epsChange", 0),
                    "ebitdaOnStock": col.get("ebitdaOnStock", 0),
                    "grossProfitMargin": col.get("grossProfitMargin", 0),
                    "operatingProfitMargin": col.get("operatingProfitMargin", 0),
                    "postTaxMargin": col.get("postTaxMargin", 0),
                    "debtOnEquity": col.get("debtOnEquity", 0),
                    "debtOnAsset": col.get("debtOnAsset", 0),
                    "debtOnEbitda": col.get("debtOnEbitda", 0),
                    "shortOnLongDebt": col.get("shortOnLongDebt", 0),
                    "assetOnEquity": col.get("assetOnEquity", 0),
                    "capitalBalance": col.get("capitalBalance", 0),
                    "cashOnEquity": col.get("cashOnEquity", 0),
                    "cashOnCapitalize": col.get("cashOnCapitalize", 0),
                    "cashCirculation": col.get("cashCirculation", 0),
                    "revenueOnWorkCapital": col.get("revenueOnWorkCapital", 0),
                    "capexOnFixedAsset": col.get("capexOnFixedAsset", 0),
                    "revenueOnAsset": col.get("revenueOnAsset", 0),
                    "postTaxOnPreTax": col.get("postTaxOnPreTax", 0),
                    "ebitOnRevenue": col.get("ebitOnRevenue", 0),
                    "preTaxOnEbit": col.get("preTaxOnEbit", 0),
                    "payableOnEquity": col.get("payableOnEquity", 0),
                    "ebitdaOnStockChange": col.get("ebitdaOnStockChange", 0),
                    "bookValuePerShareChange": col.get("bookValuePerShareChange", 0)
                }

                # Kiểm tra trùng
                check_sql = f"""
                    SELECT COUNT(*) FROM {table}
                    WHERE ticker=%s AND yearreport=%s AND quarter=%s
                """
                cursor.execute(check_sql, (ticker, year, quarter))

                if cursor.fetchone()[0] == 0:
                    sql = f"""
                        INSERT INTO {table}
                        VALUES ({','.join(['%s'] * len(record))})
                    """
                    cursor.execute(sql, list(record.values()))

            conn.commit()
            print(f"Inserted ratio for {ticker}")

        except Exception as ex:
            print(f"Error while extracting data for {ticker}", ex)
        finally:
            conn.close()


# chạy
ratio(["ACB"])
