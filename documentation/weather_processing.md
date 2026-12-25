# CHIRPS Meteorological Data Processing

## Data Source
- CHIRPS Version 2.0 Monthly
- NOAA ERDDAP
- Spatial resolution: 0.05 degrees
- Reference period: 1991-2020
- Analysis period: January 2021 - February 2025
- Storage CRS: EPSG:32636

## Processing Workflow
1. Download regional NetCDF data.
2. Extract CHIRPS pixel centers within Ankara.
3. Calculate three-month accumulated precipitation.
4. Fit Gamma distributions for each pixel and calendar month.
5. Transform cumulative probabilities to standard normal values.
6. Calculate SPI-3.
7. Transform coordinates to EPSG:32636.
8. Export CSV and import into PostGIS.

## Results
- Source pixels: 4131
- Ankara pixels: 1083
- Source monthly records within Ankara: 446196
- Analysis months: 50
- Real meteorological records: 54150
- Synthetic meteorological records: 5000
- Total meteorological records: 59150
- Missing SPI values: 0
- Failed Gamma fits: 0
- Invalid geometries: 0
- Minimum SPI: -2.735581
- Maximum SPI: 2.659967
- Mean SPI: 0.044711

## Limitations
- CHIRPS pixel centers are not meteorological stations.
- CHIRPS has a coarser resolution than agricultural units.
- Gamma goodness-of-fit has not been independently validated.
- Available meteorological data ends in February 2025.
- August 2025 satellite observations cannot be directly
  combined with the available real meteorological records.
- Real and synthetic observations are stored separately
  using the is_synthetic attribute.
- Missing months were not artificially generated.
