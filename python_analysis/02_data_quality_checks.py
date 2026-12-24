import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

df = pd.read_csv(BASE_DIR / "data" / "ecommerce_cleaned.csv")

print("========== DATA QUALITY REPORT ==========")

print("\nTotal Rows:", len(df))
print("Total Columns:", len(df.columns))

print("\n1. Duplicate Rows:", df.duplicated().sum())

print("\n2. Missing Values:")
print(df.isna().sum())

print("\n3. Event Distribution:")
print(df["event_type"].value_counts())

print("\n4. Negative Revenue:",
      (df["revenue_inr"] < 0).sum())

print("\n5. Negative Quantity:",
      (df["quantity"] < 0).sum())

print("\n6. Missing Purchase Order IDs:",
      df.loc[df["event_type"] == "purchase", "order_id"].isna().sum())

print("\n7. Unique Users:", df["user_id"].nunique())

print("\n8. Unique Sessions:", df["session_id"].nunique())

print("\n========== QUALITY CHECK COMPLETED ==========")