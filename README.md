# AgroDrought GIS - Ankara

## Design and Development of a GIS-Based Agricultural Drought Monitoring and Spatial Decision Support System

- **University:** Hacettepe University
- **Department:** Geomatics Engineering
- **Course:** GMT 352 - Geographical Information Systems
- **Instructor:** Dr. Berk Anbaroğlu
- **Student:** Faik Geçdoğan
- **Study Area:** Ankara, Türkiye
- **Year:** 2026

## 1. Project Overview

AgroDrought GIS is a GIS-based agricultural drought monitoring and spatial decision support system developed for Ankara, Türkiye.

The project combines satellite imagery, meteorological data, agricultural land information, spatial databases and thematic mapping techniques to investigate agricultural drought conditions.

Real-world and synthetic datasets are stored separately to ensure transparency and prevent misleading interpretations.

## 2. Project Objectives

- Monitor vegetation conditions using NDVI.
- Assess vegetation moisture using NDMI.
- Calculate the Normalized Difference Drought Index (NDDI).
- Evaluate meteorological drought using SPI-3.
- Identify agricultural areas using ESA WorldCover.
- Analyse spatial and temporal drought patterns.
- Develop a PostgreSQL/PostGIS spatial database.
- Demonstrate integrated drought assessment using synthetic data.
- Support sustainable agricultural planning.

## 3. Study Area

The study area covers Ankara Province, Türkiye.

Agricultural monitoring units were generated using a 1 km grid and ESA WorldCover 2021 cropland information.

The intended analysis period was 2021-2025.

Actual data coverage:

- Meteorological analysis: January 2021 - February 2025.
- SPI reference period: 1991-2020.
- Satellite pilot analysis: 28 August 2025.
- Satellite pilot area: Polatli and surrounding areas.

All spatial database geometries use EPSG:32636.

## 4. Sustainable Development Goals

The project addresses:

- SDG 2 - Zero Hunger
- SDG 6 - Clean Water and Sanitation
- SDG 13 - Climate Action

SDG 2 is the primary focus, particularly sustainable and resilient agricultural production.

The calculated indicators support these objectives but do not constitute official UN SDG indicator measurements.

## 5. Data Sources

| Dataset | Source | Application |
|---|---|---|
| Sentinel-2 L2A | Copernicus Browser | NDVI, NDMI and NDDI |
| CHIRPS v2.0 | Climate Hazards Center / NOAA ERDDAP | Precipitation and SPI-3 |
| ESA WorldCover 2021 | European Space Agency | Cropland identification |
| Administrative boundaries | GADM | Study area and district boundaries |
| Synthetic datasets | Python | Database and system testing |

## 6. Technologies

- QGIS
- PostgreSQL 17
- PostGIS
- Python
- SQL
- GitHub
- Draw.io
- Copernicus Browser
- NumPy
- Pandas
- SciPy
- GeoPandas
- Xarray

## 7. System Design

The system includes six database entities:

- Agricultural Units
- Crop Records
- Satellite Observations
- Weather Observations
- Irrigation Points
- Drought Assessments

The following design diagrams were completed:

- Entity-Relationship Diagram
- Use Case Diagram
- Class Diagram
- Sequence Diagram

All diagrams are available in the diagrams directory.

## 8. Methodology

1. Literature review and problem definition.
2. SDG investigation.
3. Legal and ethical analysis.
4. Mini-world and requirements definition.
5. Stakeholder and actor identification.
6. Database and UML design.
7. Spatial database implementation.
8. Synthetic data generation.
9. Agricultural grid generation.
10. Sentinel-2 preprocessing and index calculation.
11. CHIRPS precipitation processing.
12. SPI-3 calculation.
13. Spatial SQL analysis.
14. Thematic map production.

## 9. Drought Indicators

### NDVI

NDVI = (B8 - B4) / (B8 + B4)

### NDMI

NDMI = (B8 - B11) / (B8 + B11)

### NDDI

NDDI = (NDVI - NDMI) / (NDVI + NDMI)

Near-zero denominators were excluded to reduce numerical instability.

### SPI-3

SPI-3 was calculated using three-month accumulated precipitation, gamma distribution fitting and standard normal transformation.

The reference period was 1991-2020.

## 10. Database Statistics

| Database Table | Real Records | Synthetic Records | Total |
|---|---:|---:|---:|
| agricultural_units | 22407 | 500 | 22907 |
| crop_records | 0 | 1000 | 1000 |
| satellite_observations | 2550 | 5000 | 7550 |
| weather_observations | 54150 | 5000 | 59150 |
| irrigation_points | 0 | 200 | 200 |
| drought_assessments | 0 | 2000 | 2000 |
| **Total** | **79107** | **13700** | **92807** |

The database includes primary keys, foreign keys, integrity constraints and spatial indexes.

## 11. Main Results

### Agricultural Land Analysis

- Total clipped grid cells: 26,370.
- Grid cells containing cropland: 22,407.
- Estimated cropland area: 987,731.61 hectares.
- Agricultural grid resolution: 1 km.

### Satellite Analysis

- Observation date: 28 August 2025.
- Valid agricultural monitoring units: 2,550.
- Calculated indicators: NDVI, NDMI and NDDI.
- Main pilot area: Polatli and surrounding areas.

### Meteorological Drought Analysis

- CHIRPS grid centers: 1,083.
- Analysis period: 50 months.
- Total meteorological observations: 54,150.
- Lowest monthly mean SPI-3: -2.0784.
- Driest observed month: January 2023.

January 2023 drought classification:

| SPI-3 Class | Grid Centers | Percentage |
|---|---:|---:|
| Extremely Dry | 647 | 59.74% |
| Severely Dry | 419 | 38.69% |
| Moderately Dry | 17 | 1.57% |
| Total | 1083 | 100% |

These percentages represent grid-center observations rather than measured drought area.

### Synthetic Integrated Drought Assessment

The August 2025 demonstration includes 200 synthetic agricultural units.

| Drought Class | Units |
|---|---:|
| Extreme | 37 |
| Severe | 38 |
| Moderate | 48 |
| Mild | 42 |
| No Drought | 35 |

Moderate to extreme drought conditions cover 61.5% of the synthetic demonstration area.

These results do not represent actual agricultural drought conditions in Ankara.

## 12. Spatial SQL Queries

Eight analytical SQL queries were implemented:

1. District-level vegetation index comparison.
2. Severe and extreme synthetic drought identification.
3. Synthetic drought area calculation.
4. Irrigation proximity analysis.
5. Nearest irrigation point analysis.
6. Annual meteorological drought analysis.
7. Repeated synthetic drought identification.
8. Synthetic indicator correlation analysis.

PostGIS spatial functions include ST_Equals, ST_DWithin and ST_Distance.

## 13. Thematic Maps

Four thematic maps were produced using QGIS:

1. Agricultural Land Distribution in Ankara.
2. NDVI Distribution - August 2025.
3. Meteorological Drought Distribution - January 2023.
4. Synthetic Integrated Drought Assessment - August 2025.

The synthetic demonstration map is available at:

[View Synthetic Drought Map](maps/Map_04_Synthetic_Drought.pdf)

All four thematic maps are available in the maps directory. The QGIS project is retained locally.

## 14. Repository Structure

    AgroDrought-GIS-Ankara/
    |-- data/
    |   |-- real/
    |   |-- synthetic/
    |-- database/
    |-- diagrams/
    |-- documentation/
    |-- literature/
    |-- maps/
    |-- report/
    |-- results/
    |-- scripts/
    |-- README.md

## 15. Limitations

- Real satellite observations are limited to a single pilot date.
- CHIRPS data coverage ends in February 2025.
- Real satellite and meteorological observations do not overlap temporally.
- Real integrated agricultural drought assessments were therefore not produced.
- The integrated drought scoring system was demonstrated using synthetic data.
- Synthetic results are not scientific validation of the drought model.
- ESA WorldCover 2021 was used for the 2025 satellite pilot.
- Satellite valid-pixel ratios were left NULL because of unresolved zonal-statistics inconsistencies.
- CHIRPS grid centers are not physical meteorological stations.
- Raw real-world datasets are retained locally because of file size and redistribution considerations.

## 16. Literature

Ergene, E. M., Bektas Balcik, F., and Balik Sanli, F. (2024).

Trends Analysis of Agricultural Drought in Central Anatolian Basin, Turkey.

The International Archives of the Photogrammetry, Remote Sensing and Spatial Information Sciences, XLVIII-4/W9-2024, 141-148.

https://doi.org/10.5194/isprs-archives-XLVIII-4-W9-2024-141-2024

The study informed the multi-index approach and the consideration of temporal variability in agricultural drought monitoring.

## 17. Project Status

- [x] Project topic selection
- [x] Study area selection
- [x] GitHub repository creation
- [x] Problem definition
- [x] SDG investigation
- [x] Legal and ethical considerations
- [x] Literature review
- [x] System requirements
- [x] Stakeholder and actor identification
- [x] Database design
- [x] ER diagram
- [x] UML diagrams
- [x] Real-world data acquisition
- [x] Synthetic data generation
- [x] Spatial database implementation
- [x] Spatial SQL queries
- [x] Drought analysis
- [x] Thematic map production
- [x] Final report
- [ ] Final submission

---

Hacettepe University - Department of Geomatics Engineering

GMT 352 - Geographical Information Systems

2026

## Final Project Report

[Download Final Report](report/AgroDrought_Final_Report.pdf)

