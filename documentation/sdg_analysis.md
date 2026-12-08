# 2. United Nations Sustainable Development Goals Analysis

## 2.1. Introduction

The United Nations Sustainable Development Goals (SDGs) provide a global framework for addressing environmental, social, and economic challenges.

Agricultural drought affects agricultural productivity, food security, water resources, and environmental sustainability. Therefore, monitoring agricultural drought through geospatial technologies can support sustainable development and evidence-based decision-making.

The AgroDrought GIS project is primarily associated with SDG 2 and additionally supports SDG 6 and SDG 13.

## 2.2. SDG 2 – Zero Hunger

### Target 2.4

Target 2.4 focuses on sustainable food production systems and resilient agricultural practices that improve productivity, maintain ecosystems, and strengthen adaptation to climate change and drought.

### Indicator 2.4.1

Proportion of agricultural area under productive and sustainable agriculture.

### Project Contribution

The proposed system will monitor agricultural vegetation conditions and identify areas exhibiting potential drought-related stress across Ankara Province.

The integration of satellite-derived vegetation indices, precipitation observations, and agricultural land information will support the spatial assessment of agricultural drought.

The system will provide:

- Spatial identification of potentially drought-affected agricultural areas.
- Monitoring of vegetation conditions through NDVI.
- Assessment of vegetation moisture conditions through NDMI.
- Comparison of agricultural drought conditions across districts.
- Identification of areas requiring further agricultural investigation.
- Support for sustainable agricultural planning.

The proposed system will provide complementary environmental information relevant to Indicator 2.4.1 rather than directly calculating the complete official indicator.

## 2.3. SDG 6 – Clean Water and Sanitation

### Target 6.4

Target 6.4 focuses on increasing water-use efficiency, ensuring sustainable freshwater withdrawals, and addressing water scarcity.

### Relevant Indicators

- Indicator 6.4.1: Change in water-use efficiency over time.
- Indicator 6.4.2: Level of water stress: freshwater withdrawal as a proportion of available freshwater resources.

### Project Contribution

Agricultural drought monitoring can support the identification of areas experiencing potential vegetation moisture stress and precipitation deficits.

The proposed system will contribute to:

- Monitoring vegetation moisture conditions.
- Identifying areas experiencing precipitation deficits.
- Supporting irrigation planning and further field investigation.
- Providing spatial information for sustainable water resource management.

The proposed datasets do not directly measure freshwater withdrawals or economic water-use efficiency. Therefore, the system will provide supporting information rather than directly calculating the official SDG 6 indicators.

## 2.4. SDG 13 – Climate Action

### Target 13.1

Target 13.1 focuses on strengthening resilience and adaptive capacity to climate-related hazards and natural disasters.

### Project Contribution

The proposed system will support climate adaptation and drought management by monitoring the spatial and temporal variability of agricultural drought.

The system will provide:

- Historical precipitation analysis.
- Meteorological drought assessment using SPI.
- Temporal monitoring of vegetation conditions.
- Identification of areas exhibiting recurring drought-related stress.
- Spatial decision support for drought adaptation planning.

The system will focus on environmental monitoring and decision support rather than operational drought forecasting.

## 2.5. Project-Specific Monitoring Indicators

The following indicators are proposed to evaluate agricultural drought conditions:

| Indicator | Unit | Data Source or Method |
|---|---|---|
| Mean NDVI | Dimensionless | Sentinel-2 |
| Mean NDMI | Dimensionless | Sentinel-2 |
| Total precipitation | mm | CHIRPS |
| Standardized Precipitation Index | Dimensionless | Historical precipitation records |
| Potentially drought-affected agricultural area | ha | Spatial analysis |
| Potentially drought-affected agricultural area ratio | % | PostGIS |
| District-level drought severity | Classification | Multi-indicator assessment |
| Temporal drought indicator variation | Indicator-dependent | Temporal analysis |

### Drought-Affected Agricultural Area Ratio

The proportion of agricultural land exhibiting potential drought-related stress will be calculated as:

Drought Area Ratio (%) = (Drought-Affected Agricultural Area / Total Evaluated Agricultural Area) × 100

This indicator will support spatial and temporal comparisons across Ankara Province.

Drought classification thresholds will be established following the literature review and data assessment. Areas without valid observations will be excluded from the evaluated agricultural area.

## 2.6. Relationship Between SDGs and System Components

| SDG | Target | System Component | Expected Contribution |
|---|---|---|---|
| SDG 2 | 2.4 | NDVI and agricultural land analysis | Sustainable agricultural monitoring |
| SDG 6 | 6.4 | NDMI and precipitation analysis | Water resource planning support |
| SDG 13 | 13.1 | SPI and temporal drought analysis | Climate adaptation and drought management |

## 2.7. Limitations

Satellite-derived vegetation indices and precipitation indicators provide complementary information about agricultural drought. However, they cannot independently represent all environmental, economic, and social dimensions of agricultural sustainability.

The project-specific indicators will not be presented as substitutes for official United Nations SDG indicators.

Additional information, including crop productivity, irrigation water consumption, freshwater availability, and field observations, would be required for a more comprehensive sustainability assessment.

Synthetic data will be clearly distinguished from real-world observations and will not be used to report actual agricultural drought conditions in Ankara.

## 2.8. References

- United Nations. Sustainable Development Goal 2. https://sdgs.un.org/goals/goal2
- United Nations. Sustainable Development Goal 6. https://sdgs.un.org/goals/goal6
- United Nations. Sustainable Development Goal 13. https://sdgs.un.org/goals/goal13
- United Nations Statistics Division. SDG Indicators Metadata Repository. https://unstats.un.org/sdgs/metadata/
