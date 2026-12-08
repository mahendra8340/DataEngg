import requests
import pyodbc
from datetime import datetime

# 1. EXTRACT: Pull live weather from Open-Meteo API for US cities
cities = [
    {"name": "New York", "lat": 40.71, "lon": -74.01},
    {"name": "Chicago", "lat": 41.88, "lon": -87.63},
    {"name": "Los Angeles", "lat": 34.05, "lon": -118.24},
    {"name": "Old Bridge", "lat": 40.40, "lon": -74.30}
]

base_url = "https://api." + "open-meteo.com" + "/v1/forecast"

weather_rows = []
for city in cities:
    query_params = {
        "latitude": city["lat"],
        "longitude": city["lon"],
        "current_weather": "true",
        "temperature_unit": "fahrenheit",
        "windspeed_unit": "mph"
    }
    response = requests.get(base_url, params=query_params)
    data = response.json()["current_weather"]
    
    weather_rows.append((
        city["name"],
        data["temperature"],
        data["windspeed"],
        datetime.now()
    ))

# 2. LOAD: Connect to local MSSQL and insert live rows
conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost\\SQLEXPRESS;"
    "DATABASE=FoodDeliveryDB;"
    "Trusted_Connection=yes;"
)

conn = pyodbc.connect(conn_str)
cursor = conn.cursor()

insert_sql = """
INSERT INTO CityWeatherLog (City, TemperatureF, WindSpeedMph, RecordedAt)
VALUES (?, ?, ?, ?)
"""

cursor.executemany(insert_sql, weather_rows)
conn.commit()
cursor.close()
conn.close()

print(f"Success! Loaded {len(weather_rows)} live US city weather records into MSSQL.")
