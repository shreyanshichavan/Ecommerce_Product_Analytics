import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
df = pd.read_csv(BASE_DIR / "data" / "ecommerce_cleaned.csv")

print("========== BUSINESS ANALYSIS ==========")

purchases = df[df["event_type"] == "purchase"]

print("\nTotal Revenue:", round(purchases["revenue_inr"].sum(), 2))
print("Total Profit:", round(purchases["profit_inr"].sum(), 2))
print("Total Orders:", purchases["order_id"].nunique())
print("Total Users:", df["user_id"].nunique())
print("Units Sold:", purchases["quantity"].sum())

print("\nCategory-wise Revenue:")
print(purchases.groupby("category")["revenue_inr"].sum()
      .sort_values(ascending=False))

print("\nRegion-wise Revenue:")
print(purchases.groupby("region")["revenue_inr"].sum()
      .sort_values(ascending=False))

print("\nTop 10 Products:")
print(purchases.groupby("product_name")["revenue_inr"].sum()
      .sort_values(ascending=False).head(10))

print("\n========== ANALYSIS COMPLETED ==========")