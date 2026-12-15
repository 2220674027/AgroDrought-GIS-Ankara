# 6. Literature Review

## 6.1. Selected Scientific Publication

**Title:** Trends Analysis of Agricultural Drought in Central Anatolian Basin, Turkey

**Authors:** E. M. Ergene, F. Bektaş Balçık, F. Balik Şanlı

**Publication Year:** 2024

**Publication:** The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences

**Volume:** XLVIII-4/W9-2024

**Pages:** 141–148

**DOI:** 10.5194/isprs-archives-XLVIII-4-W9-2024-141-2024

**License:** CC BY 4.0

## 6.2. Research Objective

Ergene et al. (2024) investigated the spatial and temporal characteristics of agricultural drought in the Central Anatolian agricultural basin between 2000 and 2023.

The study integrated satellite-derived environmental indicators and precipitation observations to evaluate agricultural drought severity, vegetation conditions, surface temperature, and long-term drought trends.

The publication was selected because of its geographical relevance to Ankara Province and its methodological relevance to the proposed AgroDrought GIS system.

## 6.3. Datasets

The study employed the following datasets:

| Dataset | Spatial Resolution | Application |
|---|---|---|
| MODIS MOD13A2 | 1 km | Vegetation and moisture index calculation |
| MODIS Land Surface Temperature | 1 km | Temperature condition assessment |
| CHIRPS | 0.05 degrees | Precipitation condition assessment |

Google Earth Engine was used to process remote sensing and precipitation datasets. R Studio was used for statistical trend analysis.

## 6.4. Methodology

The authors calculated eight remote sensing and environmental indices:

- Normalized Difference Vegetation Index (NDVI).
- Normalized Difference Water Index (NDWI).
- Normalized Difference Drought Index (NDDI).
- Vegetation Condition Index (VCI).
- Temperature Condition Index (TCI).
- Vegetation Health Index (VHI).
- Precipitation Condition Index (PCI).
- Scaled Drought Condition Index (SDCI).

Monthly observations were used to investigate annual and seasonal drought conditions.

The Mann-Kendall statistical test and Sen's slope estimator were applied to investigate temporal and spatial trends.

## 6.5. Principal Findings

The study identified considerable spatial and seasonal variability in agricultural drought conditions across the Central Anatolian agricultural basin.

The annual NDDI value reached 0.567 in 2016, corresponding to extreme drought according to the classification used in the publication.

The lowest annual NDDI value was 0.144 in 2002, corresponding to non-drought conditions.

The annual PCI value reached a minimum of 26.600 in 2022, corresponding to moderate drought.

The statistical trend analysis did not identify significant annual trends in the evaluated drought indices. However, significant seasonal trends were identified, including increasing NDDI values during autumn and winter.

These findings demonstrate the importance of combining complementary environmental indicators and considering seasonal variability in agricultural drought monitoring.

## 6.6. Integration into the AgroDrought GIS Project

The selected publication provides a methodological foundation for the proposed GIS-based agricultural drought monitoring system.

The following methodological concepts will be incorporated into the project:

- Integration of satellite-derived vegetation observations and precipitation datasets.
- Calculation of vegetation and moisture indices.
- Evaluation of agricultural drought using complementary environmental indicators.
- Spatial comparison of drought conditions.
- Seasonal and annual comparison of environmental observations.
- Production of thematic drought maps.

The proposed project will adapt the remote sensing approach to Sentinel-2 imagery and will focus on agricultural areas within Ankara Province.

## 6.7. Proposed Methodological Adaptations

| Component | Selected Publication | Proposed Project |
|---|---|---|
| Study area | Central Anatolian agricultural basin | Ankara Province |
| Monitoring period | 2000–2023 | 2021–2025 |
| Satellite imagery | MODIS | Sentinel-2 |
| Precipitation data | CHIRPS | CHIRPS |
| Vegetation indicator | NDVI | NDVI |
| Vegetation moisture indicator | NDWI | NDMI |
| Agricultural drought indicator | NDDI | Proposed NDDI |
| Precipitation-based indicator | PCI | Proposed SPI-3 |
| Processing platform | Google Earth Engine | Google Earth Engine |
| Spatial database | Not a primary component | PostgreSQL/PostGIS |
| Decision support | Drought assessment | Spatial and temporal database queries |

The proposed NDMI calculation uses the NIR–SWIR spectral formulation corresponding to the vegetation moisture index described as NDWI in the selected publication.

NDDI will be evaluated as an additional agricultural drought indicator.

SPI-3 is proposed as a complementary meteorological drought indicator. Its implementation will require an additional methodological reference and suitable long-term precipitation records.

## 6.8. Contribution to System Design

The literature review informs the following system design decisions:

| Design Component | Literature-Based Contribution |
|---|---|
| Agricultural Units | Spatial representation of agricultural monitoring areas |
| Satellite Observations | Storage of vegetation and moisture indicators |