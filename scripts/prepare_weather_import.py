from pathlib import Path
import pandas as pd
import geopandas as gpd

folder = Path("data/real/chirps/processed")

df = pd.read_csv(folder / "ankara_spi3.csv")

gdf = gpd.GeoDataFrame(
    df,
    geometry=gpd.points_from_xy(
        df.longitude,
        df.latitude
    ),
    crs="EPSG:4326"
).to_crs("EPSG:32636")

output = pd.DataFrame({
    "observation_date": gdf.observation_date,
    "precipitation_mm": gdf.precipitation_mm,
    "spi_value": gdf.spi_value,
    "spi_scale": 3,
    "geom": "SRID=32636;" + gdf.geometry.to_wkt(),
    "data_source": "CHIRPS v2.0 Monthly",
    "is_synthetic": False
})

output.to_csv(
    folder / "weather_observations_real.csv",
    index=False
)

print("Total records:", len(output))
print("Missing values:", output.isna().sum().sum())
print("CRS:", gdf.crs)
print("CSV export completed.")
