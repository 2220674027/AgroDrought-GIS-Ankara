# 4. Mini-world Definition

## 4.1. Introduction

The mini-world represents a simplified abstraction of the real-world environment relevant to the proposed AgroDrought GIS system.

The system focuses on agricultural drought monitoring across Ankara Province, Türkiye, by integrating agricultural land information, satellite observations, meteorological data, irrigation infrastructure information, and drought assessments within a spatial database.

## 4.2. Spatial and Temporal Scope

The spatial extent of the system covers the administrative boundaries of Ankara Province, with a particular focus on agricultural lands.

The proposed monitoring period is 2021–2025. Longer historical precipitation records will be used for meteorological drought assessment and SPI calculations.

The system will support spatial and temporal comparisons of agricultural drought indicators across agricultural analysis units and administrative districts.

## 4.3. System Boundaries

### In Scope

- Agricultural analysis units.
- Agricultural crop records.
- Satellite-derived vegetation observations.
- Meteorological and precipitation observations.
- Irrigation infrastructure information.
- Agricultural drought assessments.
- Spatial and temporal database queries.
- District-level drought comparisons.
- GIS-based thematic maps.
- Preliminary agricultural decision support.

### Out of Scope

- Personal information about farmers.
- Identifiable agricultural land ownership records.
- Agricultural product prices and financial transactions.
- Automated irrigation control.
- Operational drought forecasting.
- Definitive crop yield loss predictions.
- Real-time monitoring of individual farmers.

## 4.4. Main Entities

### 4.4.1. Agricultural Units

Agricultural units represent the spatial areas used for agricultural drought monitoring.

Each agricultural unit will have a unique identifier, district information, area, land cover information, geometry, and data source information.

If reliable agricultural parcel boundaries are unavailable, agricultural analysis units will be generated using a regular spatial grid and agricultural land cover information.

These analysis units will not be represented as official cadastral parcels.

### 4.4.2. Crop Records

Crop records represent agricultural production information associated with agricultural units.

Each record may include crop type, planting date, harvesting date, and irrigation type.

An agricultural unit may contain multiple crop records representing different agricultural seasons.

Synthetic crop records will be clearly distinguished from verified agricultural observations.

### 4.4.3. Satellite Observations

Satellite observations represent vegetation and moisture information derived from remote sensing datasets.

Each observation will include an observation date, NDVI, NDMI, valid pixel ratio, satellite information, and a reference to the associated agricultural unit.

Multiple satellite observations may be associated with a single agricultural unit over time.

### 4.4.4. Weather Observations

Weather observations represent precipitation and meteorological drought information.

Each observation will include a date, precipitation amount, SPI value where available, SPI time scale, geographical location, and data source information.

Weather observations derived from gridded precipitation datasets will be associated with grid locations rather than represented as physical meteorological stations.

Weather observations will support the assessment of precipitation variability and meteorological drought.

### 4.4.5. Irrigation Points

Irrigation points represent geographical locations associated with agricultural irrigation infrastructure.

Each irrigation point may include its type, operational status, geographical coordinates, and data source information.

Spatial relationships between irrigation points and agricultural units may be evaluated using proximity analysis.

Proximity to irrigation infrastructure will not be interpreted as proof of irrigation access or water availability.

### 4.4.6. Drought Assessments

Drought assessments represent the analytical results obtained by integrating satellite and meteorological observations.

Each assessment will be associated with an agricultural unit, an assessment date, relevant observation records, a drought score, a drought classification, and the methodology version.

The assessment methodology and classification thresholds will be established following the literature review and data quality evaluation.

## 4.5. Entity Relationships

The following preliminary relationships are proposed:

| Entity A | Relationship | Entity B |
|---|---|---|
| Agricultural Units | One-to-Many | Crop Records |
| Agricultural Units | One-to-Many | Satellite Observations |
| Agricultural Units | One-to-Many | Drought Assessments |
| Satellite Observations | One-to-Many | Drought Assessments |
| Weather Observations | One-to-Many | Drought Assessments |
| Agricultural Units | Spatial Proximity | Irrigation Points |

These relationships will be refined during the Entity-Relationship diagram and logical database design stages.

## 4.6. Spatial Representation

| Entity | Proposed Geometry Type |
|---|---|
| Agricultural Units | Polygon or MultiPolygon |
| Crop Records | Non-spatial |
| Satellite Observations | Non-spatial |
| Weather Observations | Point |
| Irrigation Points | Point |
| Drought Assessments | Non-spatial |

Non-spatial entities will be associated with geographical entities through relational database connections.

The spatial database will support geographical queries, spatial relationships, area calculations, and temporal comparisons.

## 4.7. Business Rules

- Each agricultural unit must have a unique identifier.
- Each crop record must reference an existing agricultural unit.
- Each satellite observation must reference an existing agricultural unit.
- NDVI and NDMI values must be within their valid theoretical range of -1 to +1.
- Missing or invalid observations must not be represented as zero-valued measurements.
- Precipitation values must not be negative.
- Each drought assessment must reference an existing agricultural unit.
- Observations used in drought assessments must be spatially and temporally compatible.
- Irrigation points must contain valid geographical coordinates.
- Real-world and synthetic records must be clearly distinguished.
- Drought classifications must follow documented assessment criteria.
- Areas with insufficient observations must be identified separately.
- Area and distance calculations must use appropriate coordinate reference systems.

## 4.8. Proposed Synthetic Database Size

| Entity | Proposed Number of Synthetic Records |
|---|---:|
| Agricultural Units | 500 |
| Crop Records | 1000 |
| Satellite Observations | 5000 |
| Weather Observations | 5000 |
| Irrigation Points | 200 |
| Drought Assessments | 2000 |
| Total | 13700 |

Synthetic records will be generated using consistent relational and spatial rules.

Synthetic datasets will be used to demonstrate database functionality and will not be presented as actual agricultural drought observations.

## 4.9. Expected System Functionality

The proposed mini-world will enable the system to:

- Store agricultural and environmental information.
- Monitor vegetation conditions over time.
- Analyse precipitation variability.
- Evaluate potential agricultural drought conditions.
- Compare agricultural drought indicators across districts.
- Calculate potentially drought-affected agricultural areas.
- Identify areas requiring further investigation.
- Support spatial decision-making and sustainable agricultural planning.

## 4.10. Conclusion

The defined mini-world establishes the conceptual foundation of the AgroDrought GIS system.

By representing agricultural units, crop records, satellite observations, weather observations, irrigation points, and drought assessments, the proposed system will provide an integrated framework for agricultural drought monitoring.

The mini-world will guide the development of system requirements, Entity-Relationship diagrams, UML diagrams, and the spatial database implementation.
