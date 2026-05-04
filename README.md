# 🌍 Global Climate Trends Analysis (1900–2023)

An end-to-end data analysis project exploring 120 years of global surface temperature data.  
Built with Python, SQL, and Power BI.

## 🔍 Project Overview
This project analyses the Berkeley Earth Surface Temperature dataset (328,000+ records) to uncover:
- Long-term global warming trends from 1900 to 2023
- The top 10 warmest countries by all-time average temperature
- How much each country has warmed comparing pre-1980 vs post-1980 periods
- Seasonal temperature cycles across the global dataset
- Decade-level temperature acceleration

## 🛠️ Tools Used
- **Python** (Pandas) — data cleaning and pipeline
- **SQLite** — data storage and SQL analysis
- **SQL** — aggregations, CASE statements, decade grouping
- **Power BI** — interactive dashboard and visualisation

## 📁 Project Structure
- `scripts/` — Python scripts for cleaning, loading, and exporting data
- `sql/` — all SQL queries used for analysis
- `output/` — CSV results from each SQL query
- `dashboard/` — Power BI .pbix file and preview image

## 📊 Key Findings
- Global average temperature has risen from ~18.3°C in the 1900s to ~19.5°C in the 2010s
- Mongolia and Kazakhstan show the highest warming delta post-1980 (~1.2°C increase)
- Djibouti is the hottest country by all-time average (28.88°C)

## 📂 Data Source
[Berkeley Earth Surface Temperature Dataset](https://www.kaggle.com/datasets/berkeleyearth/climate-change-earth-surface-temperature-data)