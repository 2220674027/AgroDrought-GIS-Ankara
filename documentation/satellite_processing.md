# Sentinel-2 Satellite Data Processing

## Data Source
- Copernicus Browser
- Sentinel-2 L2A
- Observation date: 28 August 2025
- Pilot study area: Polatli and surrounding areas
- CRS: EPSG:32636
- Approximate spatial resolution: 30 m

## Spectral Indices
- NDVI = (B08 - B04) / (B08 + B04)
- NDMI = (B08 - B11) / (B08 + B11)
- NDDI = (NDVI - NDMI) / (NDVI + NDMI)

## Processing
1. Download spectral bands.
2. Calculate spectral indices.
3. Filter unstable NDDI denominators.
4. Apply SCL and data availability masks.
5. Apply the 2021 WorldCover cropland mask.
6. Calculate zonal statistics.
7. Apply a minimum 30-pixel quality filter.
8. Import observations into PostGIS.
9. Match agricultural units using ST_Equals.

## Results
- Initial agricultural units: 22407
- Units with all three indices: 2762
- Accepted observations: 2550
- Successful geometry matches: 2550
- Synthetic satellite observations: 5000
- Total satellite observations: 7550

## Limitations
- The dataset represents a single-date pilot study.
- The cropland mask represents land cover in 2021.
- The NDDI denominator threshold of 0.05 is pragmatic.
- The 30-pixel threshold is not scientifically validated.
- Valid pixel ratios exceeded 1 in 1135 records.
- Maximum calculated ratio was 1.2157.
- Valid pixel ratios were stored as NULL.
- The cause of the pixel-count discrepancy remains unresolved.
- Spectral indices alone do not establish drought severity.

## Database
The observations were stored in satellite_observations
with is_synthetic set to FALSE.
