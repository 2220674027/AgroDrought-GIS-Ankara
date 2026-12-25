# Drought Assessment Methodology

## Real Meteorological Assessment

SPI-3 was calculated using CHIRPS v2.0 monthly
precipitation and a 1991-2020 reference period.

Classification rules:
- Extreme: SPI <= -2.0
- Severe: -2.0 < SPI <= -1.5
- Moderate: -1.5 < SPI <= -1.0
- Mild: -1.0 < SPI < 0
- No Drought: SPI >= 0

The Mild category is a project-specific classification.

## Meteorological Results

| Class | Records | Percentage |
|---|---:|---:|
| Extreme | 1006 | 1.86 |
| Severe | 2623 | 4.84 |
| Moderate | 4140 | 7.65 |
| Mild | 19698 | 36.38 |
| No Drought | 26683 | 49.28 |

Total records: 54150

## Annual Analysis

| Year | Months | Mean SPI | Drought Percentage |
|---|---:|---:|---:|
| 2021 | 12 | -0.120 | 5.68 |
| 2022 | 12 | 0.267 | 18.07 |
| 2023 | 12 | 0.401 | 16.59 |
| 2024 | 12 | -0.225 | 14.97 |
| 2025 | 2 | -0.824 | 26.82 |

Drought percentage represents observations with SPI <= -1.

## Satellite Assessment

Real Sentinel-2 observations: 2550
Observation date: 2025-08-28

NDVI, NDMI and NDDI were analysed across five districts.
Polatli contains 2252 observed agricultural units.

## Synthetic Integrated Assessment

Synthetic scores were generated between 0 and 100.

Classification thresholds:
- Extreme: 80-100
- Severe: 60-80
- Moderate: 40-60
- Mild: 20-40
- No Drought: 0-20

Lower thresholds are inclusive and upper thresholds
are exclusive, except the maximum score of 100.

| Class | Records | Mean Score |
|---|---:|---:|
| Extreme | 390 | 89.71 |
| Severe | 415 | 69.87 |
| Moderate | 395 | 50.30 |
| Mild | 408 | 30.06 |
| No Drought | 392 | 9.96 |

Total synthetic assessments: 2000
Incorrect classifications: 0

## Limitations

- Real satellite and meteorological dates do not overlap.
- No real integrated drought score was calculated.
- Synthetic scores demonstrate database functionality.
- Synthetic scores are not scientifically validated predictions.
- SPI percentages represent observations, not land area.
- The year 2025 contains only January and February.
- Low NDVI alone does not establish agricultural drought.
- District satellite coverage is incomplete and unequal.
