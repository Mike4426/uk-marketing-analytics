import sqlite3
from pathlib import Path

import numpy as np
import pandas as pd


BASE_SPEND = {
    "Paid Search": 1200,
    "Paid Social": 900,
    "Organic Search": 150,
    "Email": 80,
    "Display": 300,
}
CHANNELS = ["Paid Search", "Paid Social", "Organic Search", "Email", "Display"]
CHANNEL_WEIGHTS = [0.30, 0.25, 0.25, 0.15, 0.05]


def load_csv(path: Path) -> pd.DataFrame:
    return pd.read_csv(path)


def build_channel_spend(orders: pd.DataFrame, seed: int = 42) -> pd.DataFrame:
    dates = pd.date_range(
        start=orders["order_datetime"].min().date(),
        end=orders["order_datetime"].max().date(),
        freq="D",
    )
    channels = list(BASE_SPEND.keys())
    spend = pd.DataFrame(
        [(d, ch) for d in dates for ch in channels],
        columns=["date", "channel"],
    )
    rng = pd.Series(np.random.default_rng(seed).uniform(0.7, 1.3, size=len(spend)))
    spend["daily_spend"] = spend["channel"].map(BASE_SPEND).values * rng
    return spend


def assign_acquisition_channels(acq: pd.DataFrame, seed: int = 42) -> pd.DataFrame:
    rng = np.random.default_rng(seed)
    acq = acq.copy()
    acq["acquisition_channel"] = rng.choice(
        CHANNELS,
        size=len(acq),
        p=CHANNEL_WEIGHTS,
    )
    return acq


def main() -> None:
    db_path = Path("uk_marketing.db")
    orders_path = Path("data/processed/orders_uk_sales.csv")
    acq_path = Path("data/processed/customer_acquisition_base.csv")
    sample_path = Path("data/sample/online_retail_sample.csv")

    orders = pd.read_csv(orders_path, parse_dates=["order_datetime"])
    acq = pd.read_csv(acq_path, parse_dates=["acquisition_datetime"])
    acq = assign_acquisition_channels(acq)
    spend = build_channel_spend(orders)

    with sqlite3.connect(db_path) as conn:
        orders.to_sql("orders_uk_sales", conn, if_exists="replace", index=False)
        acq.to_sql("acq_channels", conn, if_exists="replace", index=False)
        spend.to_sql("channel_spend", conn, if_exists="replace", index=False)

        if sample_path.exists():
            sample = pd.read_csv(sample_path)
            sample.to_sql("online_retail_sample", conn, if_exists="replace", index=False)

    print("Created", db_path)
    print("Tables: orders_uk_sales, acq_channels, channel_spend, online_retail_sample (if present)")


if __name__ == "__main__":
    main()
