# Real Data Processing

## Data Sources

- ESA WorldCover 2021 v200
- GADM Administrative Boundaries
- Raster resolution: 10 m
- Grid resolution: 1 km
- CRS: EPSG:32636

## Processing Steps

1. Extraction of Ankara administrative boundaries.
2. Generation of a 1 km polygon grid.
3. Clipping the grid to Ankara province.
4. Merging and clipping WorldCover raster tiles.
5. Extraction of cropland pixels (Class 40).
6. Calculation of cropland area using zonal statistics.
7. Selection of grid cells containing cropland.
8. Assignment of district names using spatial joins.
9. Importing spatial data into PostgreSQL/PostGIS.
10. Geometry validation and area correction.

## Results

| Parameter | Value |
|---|---:|
| Initial clipped grid cells | 26370 |
| Agricultural grid cells | 22407 |
| Represented districts | 24 |
| Estimated cropland area (ha) | 987731.61 |
| Average cropland area (ha) | 44.08 |
| Maximum cropland area (ha) | 100 |
| Records exceeding geometry area tolerance | 26 |
| Maximum area difference (ha) | 0.3759 |
| Synthetic agricultural units | 500 |
| Total agricultural units | 22907 |

## Data Quality and Limitations

All imported geometries passed geometry validity and CRS checks.

Cropland areas exceeding their geometry areas were capped using the SQL LEAST function. Original values were preserved in the staging table.

Agricultural units represent grid-based cropland estimates rather than cadastral parcels.

District assignment is based on the largest spatial overlap.

Real and synthetic records are separated using the is_synthetic attribute.

The results represent estimated cropland distribution based on 2021 land cover data, not actual drought conditions.

District coverage and minimum area precision require further verification.

Raw spatial datasets are not published due to file size and licensing considerations.
