# 1. Problem Definition

## 1.1. Background

Agricultural drought is a significant environmental challenge that affects agricultural productivity, food security, and the sustainable management of water resources. Climate variability, insufficient precipitation, increasing temperatures, and inadequate soil moisture can negatively affect crop development and agricultural production.

Ankara Province, located in Central Anatolia, Türkiye, contains extensive agricultural areas where both rain-fed and irrigated farming activities are carried out. Monitoring agricultural drought in these areas is important for sustainable agricultural planning and water resource management.

## 1.2. Problem Statement

Agricultural drought varies across geographical locations and time periods. Conventional meteorological observations alone may not adequately represent the spatial variability of vegetation conditions and agricultural drought.

Satellite imagery, meteorological datasets, and agricultural land information can provide complementary observations. However, integrating these heterogeneous datasets into a unified spatial information system requires appropriate data modelling, spatial database design, and analytical methods.

Therefore, there is a need for an integrated GIS-based system that supports the monitoring, analysis, and visualisation of agricultural drought conditions across Ankara Province.

## 1.3. Project Aim

The main aim of this project is to design and develop a GIS-based agricultural drought monitoring and spatial decision support system for Ankara, Türkiye.

The proposed system will integrate remote sensing observations, precipitation data, agricultural land information, and spatial database technologies to identify agricultural areas potentially affected by drought and support sustainable agricultural decision-making.

## 1.4. Research Questions

1. How do agricultural drought indicators vary spatially across Ankara Province?
2. How do vegetation health and moisture conditions change over time?
3. What is the relationship between precipitation variability and vegetation conditions?
4. Which agricultural areas exhibit relatively high levels of drought-related stress?
5. How do agricultural drought conditions differ among the districts of Ankara?
6. How can a spatial database support agricultural drought monitoring and decision-making?

## 1.5. Proposed Solution

The proposed system will integrate the following components:

- Sentinel-2 satellite imagery for vegetation and moisture monitoring.
- Normalized Difference Vegetation Index (NDVI) for vegetation condition assessment.
- Normalized Difference Moisture Index (NDMI) for vegetation moisture assessment.
- Standardized Precipitation Index (SPI) for meteorological drought assessment.
- CHIRPS precipitation data for historical rainfall analysis.
- Agricultural land information derived from land cover datasets.
- PostgreSQL and PostGIS for spatial data storage and management.
- Spatial and temporal queries for drought assessment.
- GIS-based thematic maps for visualisation and decision support.

The proposed system will combine these components to identify spatial and temporal drought patterns.

## 1.6. Study Area and Scope

The study area covers the administrative boundaries of Ankara Province, Türkiye, with a particular focus on agricultural lands.

The proposed monitoring period is between 2021 and 2025. A longer historical precipitation record will be used to calculate SPI.

The system will focus on agricultural drought monitoring, spatial database implementation, and decision support rather than operational drought forecasting.

## 1.7. Expected Benefits

The proposed system is expected to:

- Improve the spatial understanding of agricultural drought conditions.
- Support sustainable agricultural planning.
- Identify agricultural areas requiring further investigation.
- Support water resource management decisions.
- Enable comparisons between different geographical areas and time periods.
- Provide a reproducible GIS-based agricultural drought monitoring framework.

## 1.8. Limitations

Satellite-derived vegetation indices may be influenced by crop type, harvesting periods, irrigation practices, seasonal variability, and atmospheric conditions.

Therefore, low NDVI or NDMI values will not be interpreted as direct evidence of agricultural drought without considering additional environmental indicators.

Synthetic data will be used to demonstrate database functionality and will be clearly distinguished from real-world observations.
