import pandas as pd
import matplotlib.pyplot as plt
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
df = pd.read_csv(BASE_DIR / "data" / "ecommerce_cleaned.csv")

OUTPUT_DIR = BASE_DIR / "visualizations" / "EDA_Charts"
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

purchases = df[df["event_type"] == "purchase"]

# 1. Category Revenue
purchases.groupby("category")["revenue_inr"].sum().plot(
    kind="bar", color="teal", figsize=(9, 5)
)
plt.title("Revenue by Category")
plt.ylabel("Revenue (INR)")
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "01_category_revenue.png")
plt.close()

# 2. Region Revenue
purchases.groupby("region")["revenue_inr"].sum().plot(
    kind="bar", color="steelblue", figsize=(9, 5)
)
plt.title("Revenue by Region")
plt.ylabel("Revenue (INR)")
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "02_region_revenue.png")
plt.close()

# 3. Monthly Revenue
purchases.groupby("month")["revenue_inr"].sum().plot(
    kind="line", marker="o", figsize=(9, 5)
)
plt.title("Monthly Revenue Trend")
plt.ylabel("Revenue (INR)")
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "03_monthly_revenue.png")
plt.close()

# 4. Event Distribution
df["event_type"].value_counts().plot(
    kind="bar", color="coral", figsize=(9, 5)
)
plt.title("Customer Event Distribution")
plt.ylabel("Event Count")
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "04_event_distribution.png")
plt.close()

print("EDA Completed!")
print("Charts saved in:", OUTPUT_DIR)