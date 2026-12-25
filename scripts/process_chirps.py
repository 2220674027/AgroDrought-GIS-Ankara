from pathlib import Path
import xarray as xr
import numpy as np
import geopandas as gpd

root = Path("data/real")

ds = xr.open_dataset(
    root / "chirps/raw/chirps_ankara_1990_2025_02.nc"
)

ankara = gpd.read_file(root / "ADM_1.gpkg")
ankara = ankara.to_crs("EPSG:4326")

lon, lat = np.meshgrid(
    ds.longitude.values,
    ds.latitude.values
)

points = gpd.GeoDataFrame(
    {
        "latitude": lat.ravel(),
        "longitude": lon.ravel()
    },
    geometry=gpd.points_from_xy(
        lon.ravel(),
        lat.ravel()
    ),
    crs="EPSG:4326"
)

boundary = ankara.geometry.union_all()

selected = points[
    points.geometry.intersects(boundary)
].copy()

selected = selected.reset_index(drop=True)
selected["pixel_id"] = selected.index + 1

rainfall = ds["precip"].sel(
    latitude=xr.DataArray(
        selected.latitude.values,
        dims="pixel"
    ),
    longitude=xr.DataArray(
        selected.longitude.values,
        dims="pixel"
    )
)

rainfall = rainfall.assign_coords(
    pixel=selected.pixel_id.values
)

df = rainfall.to_dataframe(
    name="precipitation_mm"
).reset_index()

df = df.rename(columns={
    "pixel": "pixel_id",
    "time": "observation_date"
})

df.loc[
    df["precipitation_mm"] < 0,
    "precipitation_mm"
] = np.nan

output = root / "chirps/processed"
output.mkdir(parents=True, exist_ok=True)

df.to_csv(
    output / "ankara_monthly_rainfall.csv",
    index=False
)

print("Total source pixels:", len(points))
print("Ankara pixels:", len(selected))
print("Monthly records:", len(df))
print("Missing rainfall:", df.precipitation_mm.isna().sum())
print("Minimum rainfall:", df.precipitation_mm.min())
print("Maximum rainfall:", df.precipitation_mm.max())
print("Processing completed.")
