import pandas as pd
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

input_file = BASE_DIR / "data" / "ecommerce_product_analytics_40000.csv"
output_file = BASE_DIR / "data" / "ecommerce_cleaned.csv"

df = pd.read_csv(input_file)

print("Original rows:", len(df))

# Check missing values
print("\nMissing Values:")
print(df.isna().sum())

# Remove exact duplicate rows
print("\nDuplicate rows:", df.duplicated().sum())
df = df.drop_duplicates()

# Correct date formats
df["event_timestamp_utc"] = pd.to_datetime(
    df["event_timestamp_utc"], errors="coerce", utc=True
)

df["event_date"] = pd.to_datetime(
    df["event_date"], errors="coerce"
)

# Correct numeric formats
numeric_columns = [
    "list_price_inr",
    "discount_pct",
    "unit_price_inr",
    "quantity",
    "revenue_inr",
    "cost_inr",
    "profit_inr"
]

for col in numeric_columns:
    df[col] = pd.to_numeric(df[col], errors="coerce")

# Check purchase orders
print("\nPurchase Events:", (df["event_type"] == "purchase").sum())
print("Missing Purchase Order IDs:",
      df.loc[df["event_type"] == "purchase", "order_id"].isna().sum())

# Save cleaned dataset
df.to_csv(output_file, index=False)

print("\nCleaned rows:", len(df))
print("Saved:", output_file)
print("\n========== DATA CLEANING COMPLETED ==========")