from pathlib import Path
import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "sales_dataset_raw.csv"
CLEAN = ROOT / "data" / "sales_dataset_clean.csv"

def load_data(path=RAW):
    return pd.read_csv(path, parse_dates=["order_date"])

def clean_data(df):
    df = df.drop_duplicates(subset=["order_id"]).copy()
    df["city"] = df["city"].fillna("Məlum deyil")
    df = df[(df["quantity"] > 0) & (df["unit_price"] > 0)]
    df["discount_rate"] = df["discount_rate"].fillna(0).clip(0, 1)
    df["total_amount"] = (
        df["quantity"] * df["unit_price"] * (1 - df["discount_rate"])
    ).round(2)
    return df

def calculate_statistics(df):
    values = df["total_amount"].to_numpy(dtype=float)
    return {
        "count": int(values.size),
        "mean": float(np.mean(values)),
        "median": float(np.median(values)),
        "std": float(np.std(values)),
        "min": float(np.min(values)),
        "max": float(np.max(values)),
        "total_revenue": float(np.sum(values)),
    }

def main():
    data = clean_data(load_data())
    data.to_csv(CLEAN, index=False, encoding="utf-8-sig")
    stats = calculate_statistics(data)
    print("Təmizlənmiş sətir sayı:", len(data))
    for key, value in stats.items():
        print(f"{key}: {value:.2f}" if isinstance(value, float) else f"{key}: {value}")

if __name__ == "__main__":
    main()
