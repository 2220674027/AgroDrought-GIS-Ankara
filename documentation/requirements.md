# 5. System Requirements – Part I

## 5.1. Introduction

The system requirements define the expected functionality and quality characteristics of the proposed AgroDrought GIS system.

The system is designed to integrate agricultural land information, satellite observations, meteorological data, irrigation infrastructure information, and spatial database technologies to support agricultural drought monitoring across Ankara Province, Türkiye.

The requirements are classified into functional and non-functional requirements.

## 5.2. Functional Requirements

Functional requirements describe the operations and services that the proposed system must support.

| ID | Requirement | Description |
|---|---|---|
| FR-01 | Agricultural Land Management | The system shall store, manage, and retrieve agricultural analysis units and their spatial attributes. |
| FR-02 | Crop Record Management | The system shall store agricultural crop records associated with agricultural analysis units. |
| FR-03 | Satellite Data Integration | The system shall support the integration of processed Sentinel-2 observations. |
| FR-04 | NDVI Analysis | The system shall support the calculation, storage, and retrieval of NDVI values. |
| FR-05 | NDMI Analysis | The system shall support the calculation, storage, and retrieval of NDMI values. |
| FR-06 | Meteorological Data Integration | The system shall support the integration of historical precipitation observations. |
| FR-07 | SPI Analysis | The system shall support meteorological drought assessment using SPI values calculated from suitable historical precipitation records. |
| FR-08 | Drought Assessment | The system shall integrate complementary environmental indicators to generate preliminary agricultural drought assessments. |
| FR-09 | Spatial Querying | The system shall support spatial relationships, area calculations, distance calculations, and geographical filtering. |
| FR-10 | Temporal Analysis | The system shall support the comparison of environmental observations across different time periods. |
| FR-11 | District Comparison | The system shall support district-level comparisons of agricultural drought indicators across Ankara Province. |
| FR-12 | Irrigation Proximity Analysis | The system shall support distance-based analysis between agricultural units and irrigation infrastructure. |
| FR-13 | Drought Area Calculation | The system shall calculate the total area and proportion of evaluated agricultural land exhibiting potential drought-related stress. |
| FR-14 | Map Visualisation | The system shall support the visualisation of agricultural drought indicators and assessment results through GIS-based thematic maps. |
| FR-15 | Data Source Management | The system shall clearly distinguish real-world observations from synthetic demonstration records. |
| FR-16 | Result Export | The system shall support the export of selected query results and spatial datasets for reporting and further analysis. |

## 5.3. Non-functional Requirements

Non-functional requirements describe the quality, operational, and technical characteristics of the proposed system.

| ID | Requirement | Description |
|---|---|---|
| NFR-01 | Accuracy | The system shall apply appropriate preprocessing, coordinate reference systems, and data quality controls. |
| NFR-02 | Performance | The system shall use appropriate database indexes and efficient spatial queries. |
| NFR-03 | Security | The system shall protect database credentials and restrict unauthorised data modification. |
| NFR-04 | Data Integrity | The system shall maintain relational and spatial data integrity using appropriate constraints. |
| NFR-05 | Usability | The system shall provide understandable query outputs, documentation, and thematic maps. |
| NFR-06 | Scalability | The database design shall support the integration of additional agricultural units and environmental observations. |
| NFR-07 | Interoperability | The system shall support integration with PostgreSQL, PostGIS, QGIS, Python, and standard geospatial data formats. |
| NFR-08 | Reproducibility | Data processing procedures, analysis methods, and database queries shall be documented. |
| NFR-09 | Maintainability | The system shall support future modifications to datasets, database structures, and assessment methods. |
| NFR-10 | Reliability | Missing, invalid, and insufficient observations shall be identified and handled appropriately. |
| NFR-11 | Legal and Ethical Compliance | The system shall respect applicable data licensing, privacy, copyright, and ethical requirements. |
| NFR-12 | Transparency | Data sources, assessment criteria, uncertainties, and methodological limitations shall be clearly documented. |

## 5.4. Data Requirements

The proposed system will integrate the following data categories.

| Data Category | Proposed Source | Representation |
|---|---|---|
| Agricultural land information | ESA WorldCover and derived analysis units | Raster and polygon |
| Satellite observations | Sentinel-2
