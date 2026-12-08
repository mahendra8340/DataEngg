import os
import logging
import requests
import pyodbc
from datetime import datetime
from dotenv import load_dotenv

# 1. Load environment variables from .env
load_dotenv()
DB_SERVER = os.getenv("DB_SERVER")
DB_NAME = os.getenv("DB_NAME")

# 2. Configure structured logging (writes to both file and terminal)
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s",
    handlers=[
        logging.FileHandler("pipeline.log"),
        logging.StreamHandler()
    ]
)

def fetch_city_weather(cities):
    base_url = "https://api." + "open-meteo.com" + "/v1/forecast"
    rows = []
    for city in cities:
        try:
            params = {
                "latitude": city["lat"],
                "longitude": city["lon"],
                "current_weather": "true",
                "temperature_unit": "fahrenheit",
                "windspeed_unit": "mph"
            }
            response = requests.get(base_url, params=params, timeout=10)
            response.raise_for_status()  # Raises error if HTTP status != 200
            data = response.json()["current_weather"]
            
            rows.append((city["name"], data["temperature"], data["windspeed"], datetime.now()))
            logging.info(f"Fetched weather for {city['name']}: {data['temperature']}°F")
        except Exception as e:
            logging.error(f"Failed to fetch weather for {city['name']}: {e}")
    return rows

def load_to_mssql(rows):
    if not rows:
        logging.warning("No rows to insert. Skipping database load.")
        return

    conn = None
    try:
        conn_str = (
            f"DRIVER={{ODBC Driver 17 for SQL Server}};"
            f"SERVER={DB_SERVER};"
            f"DATABASE={DB_NAME};"
            f"Trusted_Connection=yes;"
        )
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.executemany(
            "INSERT INTO CityWeatherLog (City, TemperatureF, WindSpeedMph, RecordedAt) VALUES (?, ?, ?, ?)",
            rows
        )
        conn.commit()
        logging.info(f"Successfully loaded {len(rows)} rows into {DB_NAME}.dbo.CityWeatherLog.")
    except Exception as e:
        logging.error(f"Database load failed: {e}")
    finally:
        if conn:
            conn.close()
            logging.info("Database connection closed safely.")

if __name__ == "__main__":
    logging.info("--- Starting Weather ETL Pipeline ---")
    us_cities = [
        {"name": "New York", "lat": 40.71, "lon": -74.01},
        {"name": "Chicago", "lat": 41.88, "lon": -87.63},
        {"name": "Los Angeles", "lat": 34.05, "lon": -118.24},
        {"name": "Old Bridge", "lat": 40.40, "lon": -74.30},
        {"name": "Dump", "lat": 9999, "lon": -9999}  # Invalid coordinates to test error handling
    ]
    weather_data = fetch_city_weather(us_cities)
    load_to_mssql(weather_data)
    logging.info("--- Pipeline Finished ---")
