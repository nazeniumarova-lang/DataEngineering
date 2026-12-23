from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "sales_dataset_clean.csv"
OUT = ROOT / "reports"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(DATA, parse_dates=["order_date"])

monthly = df.assign(month=df["order_date"].dt.to_period("M").astype(str)).groupby("month")["total_amount"].sum()
monthly.plot(kind="line", figsize=(10,5), title="Aylıq satış gəliri")
plt.xlabel("Ay"); plt.ylabel("Gəlir (AZN)"); plt.tight_layout()
plt.savefig(OUT / "monthly_revenue.png"); plt.close()

category = df.groupby("category")["total_amount"].sum().sort_values(ascending=False)
category.plot(kind="bar", figsize=(9,5), title="Kateqoriyalar üzrə gəlir")
plt.xlabel("Kateqoriya"); plt.ylabel("Gəlir (AZN)"); plt.xticks(rotation=25)
plt.tight_layout(); plt.savefig(OUT / "category_revenue.png"); plt.close()

city = df.groupby("city")["total_amount"].sum().sort_values(ascending=False)
city.plot(kind="bar", figsize=(9,5), title="Şəhərlər üzrə satış gəliri")
plt.xlabel("Şəhər"); plt.ylabel("Gəlir (AZN)"); plt.xticks(rotation=25)
plt.tight_layout(); plt.savefig(OUT / "city_revenue.png"); plt.close()
print("Qrafiklər reports/ qovluğunda yaradıldı.")
