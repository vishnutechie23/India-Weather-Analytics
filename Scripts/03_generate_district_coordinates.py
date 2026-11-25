
import json
import pandas as pd
from shapely.geometry import shape
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

master_file = BASE_DIR / "data/processed/india_district_master.csv"
geojson_file = BASE_DIR / "data/raw/india_district_boundaries.geojson"
output_file = BASE_DIR / "data/processed/india_district_coordinates_final.csv"

master = pd.read_csv(master_file, dtype=str)

with open(geojson_file, encoding="utf-8") as f:
    geo_data = json.load(f)

coordinates = {}

for feature in geo_data["features"]:
    prop = feature["properties"]

    state_code = str(prop["state_lgd"]).strip()
    district_code = str(prop["dist_lgd"]).strip()

    point = shape(feature["geometry"]).representative_point()

    coordinates[(state_code, district_code)] = {
        "latitude": point.y,
        "longitude": point.x
    }

master["key"] = list(zip(master["state_code"], master["district_code"]))

master["latitude"] = master["key"].map(
    lambda k: coordinates.get(k, {}).get("latitude")
)

master["longitude"] = master["key"].map(
    lambda k: coordinates.get(k, {}).get("longitude")
)

master.drop(columns="key").to_csv(output_file, index=False)

print("Total districts:", len(master))
print("Coordinates found:", master["latitude"].notna().sum())
print("Coordinates missing:", master["latitude"].isna().sum())
print("Saved:", output_file)
