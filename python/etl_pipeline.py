import pandas as pd
import numpy as np
import psycopg2
from sqlalchemy import create_engine

print("VISHV-G Technologies")
print("Data Warehouse ETL Pipeline Started")

print("Python libraries loaded successfully!")


from sqlalchemy import create_engine
from urllib.parse import quote_plus

password = quote_plus("VishvNew@2026")

engine = create_engine(
    f"postgresql+psycopg2://postgres:{password}@localhost:5432/vishvg_datawarehouse"
)

with engine.connect() as connection:
    print("PostgreSQL Connected Successfully!")


import pandas as pd

query = "SELECT * FROM fact_sales"

df = pd.read_sql(query, engine)

print(df.head())

print("Missing Values:")
print(df.isnull().sum())

print("Duplicate Rows:")
print(df.duplicated().sum())

df["total_amount"] = df["total_amount"].astype(float)

print("Transformed Data:")
print(df[["sales_id", "quantity", "total_amount"]])

product_sales = df.groupby("product_id")["total_amount"].sum()

print("Product Wise Revenue:")
print(product_sales)

df.to_csv("data/processed_sales.csv", index=False)

print("Processed CSV saved successfully!")