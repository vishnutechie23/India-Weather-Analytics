
import pandas as pd

file_path = "data/raw/india_districts_raw.csv"

df = pd.read_csv(file_path)

print("Dataset Shape:", df.shape)

print("\nColumn Names:")
print(df.columns.tolist())

print("\nFirst 10 Records:")
print(df.head(10))

print("\nData Types:")
print(df.dtypes)

print("\nMissing Values:")
print(df.isnull().sum())



print("\nTotal States and UTs:")
print(df["state_name_english"].nunique())

print("\nDistricts per State / UT:")
print(
    df.groupby("state_name_english")["district_name_english"]
    .nunique()
    .sort_values(ascending=False)
)

print("\nDuplicate District Records:")
print(df.duplicated(subset=["state_code", "district_code"]).sum())

print("\nDuplicate District Names:")
print(df.duplicated(
    subset=["state_name_english", "district_name_english"]
).sum())

print("\nUnique District Count:")
print(df["district_name_english"].nunique())
