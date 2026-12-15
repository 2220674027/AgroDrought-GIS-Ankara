# 8. Stakeholders and Actors

## 8.1. Introduction

The AgroDrought GIS system is designed to support agricultural drought monitoring and spatial decision-making within Ankara Province, Türkiye.

The identification of stakeholders and actors establishes the relationship between user needs, system functionality, and the proposed spatial database.

## 8.2. Stakeholder Identification

| ID | Stakeholder | Interest in the System |
|---|---|---|
| ST-01 | Farmers | Access to information about agricultural drought conditions. |
| ST-02 | Agricultural Engineers | Assessment of vegetation conditions and agricultural drought. |
| ST-03 | GIS Specialists | Spatial data processing, analysis, and visualisation. |
| ST-04 | Ministry of Agriculture and Forestry | Sustainable agricultural planning and drought management. |
| ST-05 | State Hydraulic Works (DSİ) | Water resource and irrigation planning support. |
| ST-06 | Local Authorities | Regional agricultural and environmental planning. |
| ST-07 | Researchers | Scientific analysis and environmental monitoring. |
| ST-08 | System Administrators | Database maintenance, security, and data integrity. |

These stakeholders represent potential beneficiaries and users of the proposed system. Their identification does not imply formal institutional participation in the project.

## 8.3. System Actors

### ACT-01: GIS Analyst

The GIS Analyst is responsible for processing geospatial datasets, performing spatial analyses, and producing thematic maps.

Responsibilities:

- Import geospatial datasets.
- Process satellite imagery.
- Calculate NDVI, NDMI, and NDDI.
- Calculate SPI-3.
- Generate drought assessments.
- Execute spatial and temporal queries.
- Compare agricultural drought conditions across districts.
- Generate thematic maps.
- Export analytical results.

### ACT-02: Agricultural Specialist

The Agricultural Specialist is responsible for evaluating and interpreting agricultural drought information.

Responsibilities:

- Retrieve agricultural information.
- Examine vegetation and precipitation indicators.
- Evaluate preliminary drought assessments.
- Compare district-level drought conditions.
- Identify agricultural areas requiring further investigation.
- View and export analytical results.

### ACT-03: System Administrator

The System Administrator is responsible for maintaining the spatial database and supporting reliable system operation.

Responsibilities:

- Manage PostgreSQL and PostGIS database structures.
- Import and maintain datasets.
- Generate synthetic demonstration records.
- Maintain relational and spatial data integrity.
- Manage database access.
- Perform database backups.
- Monitor database functionality.

### ACT-04: External Data Provider

The External Data Provider represents external services and datasets that supply environmental and geographical information to the system.

Potential data providers include:

- Copernicus Sentinel-2.
- CHIRPS.
- ESA WorldCover.
- Open geospatial data providers.

External datasets may be accessed through Google Earth Engine or other documented acquisition procedures.

## 8.4. Actor–Requirement Relationships

| Actor | Associated Functional Requirements |
|---|---|
| GIS Analyst | FR-01, FR-03, FR-04, FR-05, FR-06, FR-07, FR-08, FR-09, FR-10, FR-11, FR-12, FR-13, FR-14, FR-15, FR-16 |
| Agricultural Specialist | FR-02, FR-08, FR-09, FR