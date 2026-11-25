
import pandas as pd
import requests
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

file = BASE_DIR / "data/processed/india_district_coordinates_final.csv"
df = pd.read_csv(file)

missing = ["Maihar", "Pandhurna", "MAUGANJ"]

for district in missing:
    response = requests.get(
        "https://geocoding-api.open-meteo.com/v1/search",
        params={
            "name": district,
            "count": 10,
            "countryCode": "IN",
            "language": "en"
        },
        timeout=20
    )
    response.raise_for_status()

    results = response.json().get("results", [])

    match = next(
        (x for x in results
         if x.get("admin1", "").casefold() == "madhya pradesh"),
        None
    )

    if match:
        mask = df["district_name"].str.casefold() == district.casefold()
        df.loc[mask, "latitude"] = match["latitude"]
        df.loc[mask, "longitude"] = match["longitude"]
        print(district, "->", match["name"], match["latitude"], match["longitude"])
    else:
        print("Not found:", district)

df.to_csv(file, index=False)

print("\nCoordinates found:", df["latitude"].notna().sum())
print("Coordinates missing:", df["latitude"].isna().sum())

