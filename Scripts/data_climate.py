import pandas as pd

# Load
df = pd.read_csv("Data/GlobalLandTemperaturesByCountry.csv")

# Inspect
print(df.head())
print(df.dtypes)
print(df.isnull().sum())

# Clean
df = df.dropna(subset=["AverageTemperature"])
df["dt"] = pd.to_datetime(df["dt"])
df["year"] = df["dt"].dt.year
df["month"] = df["dt"].dt.month
df = df[df["year"] >= 1900]
df.columns = ["date", "avg_temp", "avg_temp_uncertainty", "country", "year", "month"]

# Save clean version
df.to_csv("climate.csv", index=False)
print(f"Clean rows: {len(df)}")