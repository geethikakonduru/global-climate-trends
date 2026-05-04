import pandas as pd
import sqlite3

df = pd.read_csv("climate.csv")

conn = sqlite3.connect("climate.db")

df.to_sql("temperatures", conn, if_exists="replace", index=False)

# Also create a countries dimension table
countries = df[["country"]].drop_duplicates().reset_index(drop=True)
countries["country_id"] = countries.index + 1
countries.to_sql("countries", conn, if_exists="replace", index=False)

conn.close()
print("Database created.")