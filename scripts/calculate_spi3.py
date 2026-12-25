from pathlib import Path
import pandas as pd
import numpy as np
from scipy.stats import gamma, norm

folder = Path("data/real/chirps/processed")

df = pd.read_csv(
    folder / "ankara_monthly_rainfall.csv",
    parse_dates=["observation_date"]
)

df = df.sort_values(
    ["pixel_id", "observation_date"]
).reset_index(drop=True)

df["rainfall_3month"] = (
    df.groupby("pixel_id")["precipitation_mm"]
    .transform(lambda x: x.rolling(3, min_periods=3).sum())
)

df["year"] = df.observation_date.dt.year
df["month"] = df.observation_date.dt.month
df["spi_value"] = np.nan

failed_fits = 0

for (pixel_id, month), group in df.groupby(
    ["pixel_id", "month"]
):
    baseline = group.loc[
        group.year.between(1991, 2020),
        "rainfall_3month"
    ].dropna().to_numpy()

    if len(baseline) < 30:
        failed_fits += 1
        continue

    positive = baseline[baseline > 0]
    zero_probability = np.mean(baseline == 0)

    if len(positive) < 2 or np.std(positive) == 0:
        failed_fits += 1
        continue

    try:
        shape, loc, scale = gamma.fit(
            positive, floc=0
        )

        values = group.rainfall_3month.to_numpy()

        probability = (
            zero_probability
            + (1 - zero_probability)
            * gamma.cdf(
                values, shape, loc=0, scale=scale
            )
        )

        probability = np.clip(
            probability, 1e-8, 1 - 1e-8
        )

        df.loc[group.index, "spi_value"] = (
            norm.ppf(probability)
        )

    except (ValueError, RuntimeError):
        failed_fits += 1

result = df[df.year.between(2021, 2025)].copy()

result.to_csv(
    folder / "ankara_spi3.csv",
    index=False
)

print("CHIRPS pixels:", result.pixel_id.nunique())
print("Analysis months:", result.observation_date.nunique())
print("Total records:", len(result))
print("Missing SPI:", result.spi_value.isna().sum())
print("Failed fits:", failed_fits)
print("Minimum SPI:", result.spi_value.min())
print("Maximum SPI:", result.spi_value.max())
print("Mean SPI:", result.spi_value.mean())
print("SPI-3 calculation completed.")
