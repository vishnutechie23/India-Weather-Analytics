
import pandas as pd

# Read raw district dataset
df = pd.read_csv("data/raw/india_districts_raw.csv")

# Select required columns
districts = df[
    [
        "state_code",
        "state_name_english",
        "district_code",
        "district_name_english",
        "state_census2011_code",
        "district_census2011_code"
    ]
].copy()

# Rename columns
districts = districts.rename(columns={
    "state_name_english": "state_name",
    "district_name_english": "district_name"
})

# Remove unnecessary spaces
districts["state_name"] = districts["state_name"].str.strip()
districts["district_name"] = districts["district_name"].str.strip()

# Create a unique geographic identifier
districts["geo_id"] = (
    districts["state_code"].astype(str)
    + "_"
    + districts["district_code"].astype(str)
)

# Convert Census codes to nullable integers
districts["state_census2011_code"] = (
    districts["state_census2011_code"].astype("Int64")
)

districts["district_census2011_code"] = (
    districts["district_census2011_code"].astype("Int64")
)

districts["state_census2011_code"] = districts["state_census2011_code"].replace(0, pd.NA)

districts["district_census2011_code"] = districts["district_census2011_code"].replace(0, pd.NA)

# Save cleaned dataset
districts.to_csv(
    "data/processed/india_district_master.csv",
    index=False
)

print("Cleaned District Dataset:")
print(districts.head())

print("\nDataset Shape:", districts.shape)

print("\nTotal States and UTs:", districts["state_name"].nunique())

print("\nTotal Districts:", districts["geo_id"].nunique())

print("\nMissing Values:")
print(districts.isnull().sum())

print("\nDistrict master saved successfully!")
