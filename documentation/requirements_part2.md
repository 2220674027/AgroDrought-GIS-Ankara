# 9. System Requirements – Part II

## 9.1. Introduction

This document extends the preliminary system requirements defined in Part I.

The refined requirements incorporate the findings of the literature review, proposed agricultural drought monitoring methodology, stakeholder identification, and actor analysis.

The original functional and non-functional requirements remain applicable.

## 9.2. Additional Functional Requirements

| ID | Requirement | Description |
|---|---|---|
| FR-17 | NDDI Analysis | The system shall support the calculation, storage, and retrieval of NDDI values. |
| FR-18 | Agricultural Grid Generation | The system shall support the generation of agricultural analysis units using a proposed 1 km × 1 km spatial grid. |
| FR-19 | Data Quality Control | The system shall identify missing observations, invalid geometries, unreliable index values, and insufficient valid pixel coverage. |
| FR-20 | Synthetic Data Generation | The system shall support the automated generation of relationally consistent synthetic demonstration records. |
| FR-21 | Database Administration | The system shall support database maintenance, access management, integrity checks, and backups. |
| FR-22 | Seasonal Comparison | The system shall support comparisons of agricultural drought indicators across comparable agricultural seasons. |
| FR-23 | Drought Classification | The system shall classify preliminary agricultural drought conditions using documented assessment criteria. |
| FR-24 | Metadata Management | The system shall maintain information about dataset sources, observation dates, processing methods, and methodological versions. |

## 9.3. Refined Non-functional Requirements

The twelve non-functional requirements defined in Part I remain applicable.

The following implementation criteria provide additional guidance.

| Requirement | Implementation Criterion |
|---|---|
| Accuracy | Apply appropriate coordinate reference systems and data quality checks. |
| Performance | Use spatial indexes and indexes on frequently queried attributes. |
| Security | Exclude database credentials from the public repository. |
| Data Integrity | Enforce primary keys, foreign keys, and attribute constraints. |
| Usability | Provide understandable query outputs and thematic maps. |
| Scalability | Support additional analysis units and monthly observations. |
| Interoperability | Support CSV, GeoJSON, GeoPackage, and PostGIS-compatible data. |
| Reproducibility | Maintain processing scripts, SQL queries, and methodological documentation. |
| Maintainability | Organise source code and documentation using a consistent repository structure. |
| Reliability | Identify missing and insufficient observations without replacing them with artificial measurements. |
| Legal and Ethical Compliance | Respect dataset licences and distinguish real and synthetic records. |
| Transparency | Document analytical assumptions, classification criteria, and limitations. |

## 9.4. Use Case Identification

| ID | Use Case | Primary or Participating Actors |
|---|---|---|
| UC-01 | Import Environmental Data | GIS Analyst, System Administrator, External Data Provider |
| UC-02 | Generate Agricultural Units | GIS Analyst |
| UC-03 | Calculate Vegetation Indices | GIS Analyst |
| UC-04 | Calculate SPI-3 | GIS Analyst |
| UC-05 | Assess Agricultural Drought | GIS Analyst, Agricultural Specialist |
| UC-06 | Execute Spatial Queries | GIS Analyst, Agricultural Specialist, System Administrator |
| UC-07 | Compare Districts | GIS Analyst, Agricultural Specialist |
| UC-08 | Analyse Irrigation Proximity | GIS Analyst, Agricultural Specialist |
| UC-09 | Generate Thematic Maps | GIS Analyst |
| UC-10 | Export Results | GIS Analyst, Agricultural Specialist |
| UC-11 | Manage Database | System Administrator |
| UC-12 | Generate Synthetic Data | System Administrator |

These use cases will form the basis of the UML Use Case Diagram.

## 9.5. Requirement Traceability

| Use Case | Associated Requirements |
|---|---|
| UC-01 | FR-01, FR-02, FR-03, FR-06, FR-15, FR-24 |
| UC-02 | FR-01, FR-18 |
| UC-03 | FR-04, FR-05, FR-17, FR-19 |
| UC-04 | FR-06, FR-07, FR-19 |
| UC-05 | FR-08, FR-13, FR-19, FR-23 |
| UC-06 | FR-09, FR-10 |
| UC-07 | FR-11, FR-13, FR-22 |
| UC-08 | FR-09, FR-12 |
| UC-09 | FR-14 |
| UC-10 | FR-16 |
| UC-11 | FR-21, FR-24 |
| UC-12 | FR-15, FR-20 |

## 9.6. Refined Entity Requirements

The spatial database will contain six primary entities.

| Entity | Refined Responsibility |
|---|---|
| Agricultural Units | Store agricultural analysis geometries, district information, and agricultural area. |
| Crop Records | Store agricultural crop and growing season information. |
| Satellite Observations | Store monthly NDVI, NDMI, NDDI, and observation quality information. |
| Weather Observations | Store monthly precipitation and SPI-3 values. |
| Irrigation Points | Store spatial information about irrigation infrastructure. |
| Drought Assessments | Store preliminary drought classifications, associated observations, and methodological information. |

Primary keys, foreign keys, attribute types, and cardinalities will be established during Entity-Relationship modelling.

## 9.7. Proposed Database Queries

| ID | Query Objective | Proposed SQL or PostGIS Operations |
|---|---|---|
| Q-01 | Calculate average NDVI by district for a selected period. | AVG, GROUP BY |
| Q-02 | Identify agricultural units classified as severely or extremely drought-affected. | JOIN, WHERE |
| Q-03 | Calculate drought-affected agricultural area ratios by district. | SUM, GROUP BY |
| Q-04 | Identify agricultural units within a specified distance of irrigation points. | ST_DWithin |
| Q-05 | Determine the nearest recorded irrigation point for each agricultural unit. | ST_Distance |
| Q-06 | Compare annual drought indicators across the monitoring period. | EXTRACT, GROUP BY |
| Q-07 | Identify agricultural units exhibiting recurring drought-related stress. | COUNT, HAVING |
| Q-08 | Investigate the statistical association between NDVI and SPI-3. | CORR, JOIN |

Queries will apply appropriate temporal filters and data provenance controls.

Area calculations will avoid counting the same agricultural unit multiple times within a selected assessment period.

Correlation analysis will use spatially and temporally compatible observations and will not be interpreted as evidence of causation.

Irrigation proximity will not be interpreted as proof of irrigation access or water availability.

## 9.8. Refined Business Rules

- Agricultural analysis units must contain valid spatial geometries.
- Agricultural areas must not exceed the corresponding analysis unit areas.
- Satellite observations must reference existing