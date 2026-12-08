# 3. Legal and Ethical Considerations

## 3.1. Introduction

The development of a GIS-based agricultural drought monitoring and spatial decision support system requires consideration of both legal requirements and ethical principles.

The AgroDrought GIS project integrates satellite imagery, meteorological datasets, agricultural land information, and spatial database technologies. Responsible data acquisition, processing, storage, analysis, and dissemination are essential to ensure the reliability and integrity of the proposed system.

## 3.2. Legal Considerations

### 3.2.1. Personal Data Protection

The project will consider the requirements of the Turkish Personal Data Protection Law (Law No. 6698 – KVKK).

The proposed system will focus on environmental and geographical information rather than personal information.

The following information will not be collected or stored:

- Farmers' personal identification information.
- Personal contact information.
- Private financial information.
- Agricultural land ownership information linked to identifiable individuals.
- Individual location tracking information.

Agricultural analysis units will be represented using unique identifiers and geographical information without identifying individual landowners.

### 3.2.2. Data Licensing and Intellectual Property Rights

The project will primarily use publicly available geospatial and environmental datasets.

The applicable licensing conditions and attribution requirements of each dataset will be reviewed before acquisition, processing, and redistribution.

| Dataset | Provider | Legal Consideration |
|---|---|---|
| Sentinel-2 | Copernicus | Data usage conditions and attribution |
| CHIRPS | Climate Hazards Center | Usage conditions and scientific citation |
| ESA WorldCover | European Space Agency | CC BY 4.0 licence and attribution |
| Administrative boundaries | Selected open data provider | Applicable dataset licence |
| OpenStreetMap | OpenStreetMap contributors | Open Database License requirements |
| Scientific publications | Academic publishers | Copyright and academic citation |

All datasets and scientific publications used in the project will be appropriately referenced.

### 3.2.3. Data Sharing and Distribution

GitHub will be used for project documentation, source code, database scripts, and permitted datasets.

Datasets with redistribution restrictions will not be publicly uploaded. Instead, their original sources and acquisition procedures will be documented.

Large satellite datasets may be stored externally, while processing scripts and metadata will be maintained within the project repository.

### 3.2.4. Data Security

The spatial database will be designed to support secure data management.

The following measures will be considered:

- Password-protected database access.
- Appropriate user access permissions.
- Protection of database credentials.
- Regular database backups.
- Prevention of unauthorised data modification.
- Secure management of configuration files.

Database passwords, access tokens, and other sensitive credentials will not be published on GitHub.

## 3.3. Ethical Considerations

### 3.3.1. Data Accuracy and Reliability

Agricultural drought assessments depend on the quality of satellite imagery, meteorological observations, and spatial datasets.

Potential sources of uncertainty include:

- Cloud contamination.
- Differences in spatial resolution.
- Missing observations.
- Seasonal vegetation variability.
- Crop type differences.
- Harvesting activities.
- Irrigation practices.
- Meteorological data uncertainty.

Data quality limitations will be documented and considered when interpreting the results.

### 3.3.2. Transparency and Reproducibility

The methodology used in the project will be documented to ensure transparency and reproducibility.

The documentation will include:

- Data sources and acquisition dates.
- Coordinate reference systems.
- Spatial and temporal resolutions.
- Preprocessing procedures.
- Vegetation index calculations.
- Drought classification criteria.
- Database design.
- SQL queries.
- Analysis limitations.

Processing scripts and database queries will be maintained in the GitHub repository.

### 3.3.3. Responsible Use of Synthetic Data

Synthetic data will be generated to demonstrate database functionality and satisfy the database implementation requirements of the final project.

Synthetic records will be clearly distinguished from real-world observations through separate storage structures or explicit data source attributes.

Synthetic data will not be presented as actual agricultural or meteorological observations.

Results derived exclusively from synthetic data will be identified as demonstration results rather than real agricultural drought assessments for Ankara.

### 3.3.4. Fairness and Spatial Representation

The proposed system will apply consistent analytical methods across the study area.

Differences in data availability, agricultural practices, crop types, and environmental conditions will be considered when comparing districts.

Areas with insufficient or unreliable observations will be identified rather than automatically classified as drought-affected or drought-free.

### 3.3.5. Responsible Interpretation of Results

NDVI, NDMI, and SPI represent different environmental conditions and cannot independently provide a complete assessment of agricultural drought.

Low vegetation index values may result from factors other than drought.

Therefore, the proposed system will integrate complementary indicators and communicate uncertainties associated with drought classifications.

The results will be intended for monitoring, preliminary assessment, and decision support rather than definitive agricultural diagnoses or operational irrigation instructions.

### 3.3.6. Environmental and Social Responsibility

The proposed system aims to support sustainable agricultural production, responsible water resource management, and climate adaptation.

The project will provide spatial information that may assist agricultural planners, researchers, and public institutions in identifying areas requiring further investigation.

The system will not replace field observations or professional agricultural assessments.

## 3.4. Legal and Ethical Compliance Framework

| Principle | Proposed Implementation |
|---|---|
| Personal data protection | Avoid collecting identifiable personal information |
| Intellectual property | Provide appropriate citations and attribution |
| Data licensing | Review dataset-specific usage conditions |
| Data security | Protect database access and credentials |
| Transparency | Document methods and data sources |
| Reproducibility | Publish processing scripts and SQL queries |
| Data integrity | Distinguish real and synthetic observations |
| Fairness | Apply consistent analytical criteria |
| Accuracy | Perform data quality checks |
| Accountability | Report uncertainties and limitations |

## 3.5. Conclusion

The AgroDrought GIS project will incorporate legal and ethical considerations throughout its design and implementation.

By respecting data licensing conditions, protecting personal information, maintaining data integrity, and ensuring transparent analytical procedures, the proposed system aims to provide a responsible framework for agricultural drought monitoring and spatial decision support.

## 3.6. References

- Republic
