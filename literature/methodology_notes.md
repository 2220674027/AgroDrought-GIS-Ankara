# 7. Proposed Methodology

## 7.1. Study Area and Analysis Parameters

The AgroDrought GIS project focuses on agricultural drought monitoring within the administrative boundaries of Ankara Province, Türkiye.

| Parameter | Proposed Value |
|---|---|
| Study area | Ankara Province |
| Monitoring period | 2021–2025 |
| Temporal resolution | Monthly |
| Agricultural analysis grid | 1 km × 1 km |
| Geographic CRS | EPSG:4326 |
| Projected CRS | EPSG:32636 |
| Satellite imagery | Sentinel-2 Level-2A |
| Precipitation dataset | CHIRPS |
| Land cover dataset | ESA WorldCover |
| SPI reference period | 1991–2020 |
| SPI time scale | 3 months |

These preliminary parameters will be evaluated during data acquisition and processing.

## 7.2. Software and Technologies

- Google Earth Engine: Satellite imagery and environmental data processing.
- PostgreSQL: Relational database management.
- PostGIS: Spatial database operations.
- Python: Data processing and synthetic data generation.
- QGIS: Spatial analysis and thematic map production.
- Draw.io: ER and UML modelling.
- GitHub: Version control and project documentation.

## 7.3. Agricultural Analysis Units

Agricultural areas will be identified using ESA WorldCover land cover information.

A regular grid with a proposed spatial resolution of 1 km × 1 km will be generated within Ankara Province.

Grid cells will be intersected with agricultural land cover information to determine the agricultural area within each analysis unit.

Each agricultural analysis unit will contain a unique identifier, district information, agricultural area, geometry, and data provenance information.

The generated analysis units will not represent official cadastral parcels.

## 7.4. Satellite Image Preprocessing

Sentinel-2 Level-2A surface reflectance imagery will be processed using Google Earth Engine.

The proposed preprocessing workflow includes:

1. Filtering images according to the study area.
2. Filtering images according to the monitoring period.
3. Cloud and cloud-shadow masking.
4. Harmonisation of spatial resolutions.
5. Calculation of vegetation and moisture indices.
6. Generation of monthly composites.
7. Extraction of agricultural unit statistics.
8. Export of processed observations.

Missing or unreliable observations will be identified using data quality attributes.

## 7.5. Remote Sensing Indices

### 7.5.1. Normalized Difference Vegetation Index (NDVI)

NDVI represents vegetation greenness and condition.

NDVI = (B8 - B4) / (B8 + B4)

Where:

- B8 represents near-infrared reflectance.
- B4 represents red reflectance.

### 7.5.2. Normalized Difference Moisture Index (NDMI)

NDMI provides information about vegetation moisture conditions.

NDMI = (B8 - B11) / (B8 + B11)

Where:

- B8 represents near-infrared reflectance.
- B11 represents shortwave infrared reflectance.

The different native spatial resolutions of Sentinel-2 bands will be considered during processing.

### 7.5.3. Normalized Difference Drought Index (NDDI)

NDDI combines vegetation and moisture information.

NDDI = (NDVI - NDMI) / (NDVI + NDMI)

The calculation will follow the spectral approach described by Ergene et al. (2024), adapted to Sentinel-2 imagery.

Observations with zero or near-zero denominators will be excluded or flagged to avoid unstable index values.

Published NDDI classification thresholds will be evaluated before being applied to Ankara.

## 7.6. Meteorological Drought Assessment

CHIRPS precipitation observations will be used to investigate precipitation variability.

Daily precipitation observations will be aggregated into monthly precipitation totals.

The Standardized Precipitation Index at a three-month time scale (SPI-3) is proposed as a complementary meteorological drought indicator.

The proposed reference period is 1991–2020.

SPI calculations will require an appropriate probability distribution, treatment of zero precipitation, and transformation to a standard normal distribution.

An additional methodological reference will be selected before implementation.

The native spatial resolution of CHIRPS will be preserved in the interpretation of precipitation information. Assigning precipitation values to smaller agricultural units will not be interpreted as an increase in meteorological spatial resolution.

## 7.7. Agricultural Drought Assessment

Agricultural drought conditions will be evaluated using complementary vegetation, moisture, and precipitation indicators.

The proposed assessment will consider:

- NDVI.
- NDMI.
- NDDI.
- SPI-3.
- Seasonal vegetation variability.
- Data quality.
- Agricultural land coverage.

The preliminary drought classification categories are:

- No Drought.
- Mild Drought.
- Moderate Drought.
- Severe Drought.
- Extreme Drought.
- Insufficient Data.

Classification thresholds and indicator integration rules will be documented and evaluated before implementation.

## 7.8. Spatial Database Integration

Processed datasets will be integrated into a PostgreSQL/PostGIS spatial database.

The preliminary database structure includes:

- Agricultural Units.
- Crop Records.
- Satellite Observations.
- Weather Observations.
- Irrigation Points.
- Drought Assessments.

The satellite observation entity will be extended to include NDDI.

Database relationships, constraints, and spatial indexes will be established during the logical database design stage.

## 7.9. Spatial and Temporal Analysis

The system will support:

- District-level drought comparisons.
- Monthly vegetation monitoring.
- Seasonal drought comparisons.
- Agricultural drought area calculations.
- Irrigation infrastructure proximity analysis.
- Identification of recurring drought-related stress.
- Spatial and temporal filtering.

The five-year monitoring period will primarily support descriptive comparisons rather than definitive long-term climate trend conclusions.

## 7.10. Map Production

QGIS will be used to produce thematic maps representing:

- Agricultural analysis units.
- NDVI distribution.
- NDMI distribution.
- NDDI distribution.
- SPI-3 distribution.
- Agricultural drought classifications.
- District-level drought conditions.

Maps will include appropriate legends, scale bars, coordinate reference system information, and data source attribution.

## 7.11. Validation and Limitations

Data quality checks will include geometry validation, missing observation identification, attribute range checks, relational integrity checks, and verification of spatial calculations.

Synthetic records will be used to demonstrate database functionality and will remain distinguishable from real-world observations.

Without independent field observations, the resulting drought classifications will be interpreted as preliminary environmental assessments rather than validated agricultural drought diagnoses.

## 7.12. Scientific Foundation

The proposed methodology adapts the multi-indicator agricultural drought monitoring approach presented by Ergene et al. (2024).

The original MODIS-based methodology will be adapted to Sentinel-2 imagery and extended through spatial database management, agricultural analysis units, spatial SQL queries, and GIS-based decision support.

Reference:

Ergene, E. M., Bektaş Balçık, F., and Balik Şanlı, F. (2024). Trends Analysis of Agricultural Drought in Central Anatolian Basin, Turkey. The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences, XLVIII-4/W9-2024, 141–148. doi:10.5194/isprs-archives-XLVIII-4-W9-2024-141-2024.