import csv
import random
from pathlib import Path

random.seed(42)

ROOT = Path(__file__).resolve().parents[1]
OUTPUT = ROOT / "data" / "synthetic"
OUTPUT.mkdir(parents=True, exist_ok=True)

SOURCE = "Synthetic demonstration data"
SYNTHETIC = True


def save_csv(filename, records):
    path = OUTPUT / filename

    with path.open("w", newline="", encoding="utf-8") as file:
        writer = csv.DictWriter(
            file, fieldnames=list(records[0].keys())
        )
        writer.writeheader()
        writer.writerows(records)

    print(f"{filename}: {len(records)} records")


units = []
crops = []
satellites = []
weather = []
irrigation = []
assessments = []

districts = [
    "Polatli", "Haymana", "Bala",
    "Golbasi", "Sereflikochisar",
    "Cihanbeyli_Demo"
]

# Use Ankara demonstration district labels only
districts[-1] = "Kulu_Demo"
districts[-1] = "Kalecik"

crop_types = [
    "Wheat", "Barley", "Sunflower",
    "Chickpea", "Sugar Beet"
]

dates = [
    f"{year}-{month:02d}-01"
    for year in range(2021, 2026)
    for month in [5, 8]
]

# 1. AGRICULTURAL UNITS — 500 records

for i in range(1, 501):

    x = 450000 + ((i - 1) % 25) * 1000
    y = 4380000 + ((i - 1) // 25) * 1000

    geom = (
        f"MULTIPOLYGON ((({x} {y}, "
        f"{x+1000} {y}, "
        f"{x+1000} {y+1000}, "
        f"{x} {y+1000}, {x} {y})))"
    )

    units.append({
        "unit_id": i,
        "district_name": random.choice(districts),
        "area_ha": 100,
        "land_cover_type": "Cropland",
        "geom": geom,
        "data_source": SOURCE,
        "is_synthetic": SYNTHETIC
    })

    # 2. CROP RECORDS — 1000 records

    for year in [2024, 2025]:

        crops.append({
            "crop_record_id": len(crops) + 1,
            "unit_id": i,
            "crop_type": random.choice(crop_types),
            "planting_date": f"{year}-04-01",
            "harvest_date": f"{year}-09-01",
            "irrigation_type": random.choice([
                "Rainfed", "Drip", "Sprinkler"
            ]),
            "data_source": SOURCE,
            "is_synthetic": SYNTHETIC
        })

    for date in dates:

        severity = random.random()

        ndvi = round(
            0.80 - 0.60 * severity, 4
        )

        ndmi = round(
            0.35 - 0.45 * severity, 4
        )

        denominator = ndvi + ndmi

        nddi = (
            round((ndvi - ndmi) / denominator, 4)
            if abs(denominator) > 0.000001
            else None
        )

        # 3. SATELLITE OBSERVATIONS — 5000 records

        observation_id = len(satellites) + 1

        satellites.append({
            "observation_id": observation_id,
            "unit_id": i,
            "observation_date": date,
            "ndvi": ndvi,
            "ndmi": ndmi,
            "nddi": nddi,
            "valid_pixel_ratio": round(
                random.uniform(0.80, 1.00), 4
            ),
            "satellite_name": "Sentinel-2 (Simulated)",
            "data_source": SOURCE,
            "is_synthetic": SYNTHETIC
        })

        # 4. WEATHER OBSERVATIONS — 5000 records

        weather_id = len(weather) + 1

        spi = round(1.5 - 4 * severity, 3)

        precipitation = round(
            80 * (1 - severity), 2
        )

        weather.append({
            "weather_id": weather_id,
            "observation_date": date,
            "precipitation_mm": precipitation,
            "spi_value": spi,
            "spi_scale": 3,
            "geom": f"POINT ({x+500} {y+500})",
            "data_source": SOURCE,
            "is_synthetic": SYNTHETIC
        })

        # 5. DROUGHT ASSESSMENTS — 2000 records

        if i <= 200:

            score = round(severity * 100, 2)

            if score < 20:
                drought_class = "No Drought"
            elif score < 40:
                drought_class = "Mild"
            elif score < 60:
                drought_class = "Moderate"
            elif score < 80:
                drought_class = "Severe"
            else:
                drought_class = "Extreme"

            assessments.append({
                "assessment_id": len(assessments) + 1,
                "unit_id": i,
                "observation_id": observation_id,
                "weather_id": weather_id,
                "assessment_date": date,
                "drought_score": score,
                "drought_class": drought_class,
                "methodology_version": "Synthetic-v1.0",
                "data_source": SOURCE,
                "is_synthetic": SYNTHETIC
            })

# 6. IRRIGATION POINTS — 200 records

for i in range(1, 201):

    x = random.uniform(450000, 475000)
    y = random.uniform(4380000, 4400000)

    irrigation.append({
        "irrigation_id": i,
        "irrigation_type": random.choice([
            "Well", "Canal", "Reservoir"
        ]),
        "operational_status": random.choice([
            "Active", "Inactive"
        ]),
        "geom": f"POINT ({x:.2f} {y:.2f})",
        "data_source": SOURCE,
        "is_synthetic": SYNTHETIC
    })

# EXPORT CSV FILES

datasets = [
    ("agricultural_units.csv", units, 500),
    ("crop_records.csv", crops, 1000),
    ("satellite_observations.csv", satellites, 5000),
    ("weather_observations.csv", weather, 5000),
    ("irrigation_points.csv", irrigation, 200),
    ("drought_assessments.csv", assessments, 2000)
]

for filename, records, expected in datasets:
    assert len(records) == expected
    save_csv(filename, records)

total = sum(len(records) for _, records, _ in datasets)

print("-" * 45)
print(f"TOTAL SYNTHETIC RECORDS: {total}")
print("Synthetic data generation completed.")
print(f"Output directory: {OUTPUT}")