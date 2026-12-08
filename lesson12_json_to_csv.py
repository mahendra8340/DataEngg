import json
import csv

# 1. EXTRACT: Read the raw JSON file
with open("raw_api_orders.json", "r") as json_file:
    orders = json.load(json_file)

# 2. TRANSFORM: Keep only SUCCESS payments and flatten nested fields
clean_rows = []
for order in orders:
    if order["payment"]["status"] == "SUCCESS":
        clean_rows.append({
            "OrderID": order["order_id"],
            "RestaurantName": order["restaurant"]["name"],
            "City": order["restaurant"]["city"],
            "BillAmount": order["payment"]["bill"],
            "TipAmount": order["payment"]["tip"],
            "TotalAmount": order["payment"]["bill"] + order["payment"]["tip"]
        })

# 3. LOAD: Write clean rows to a CSV file
with open("clean_orders.csv", "w", newline="") as csv_file:
    fieldnames = ["OrderID", "RestaurantName", "City", "BillAmount", "TipAmount", "TotalAmount"]
    writer = csv.DictWriter(csv_file, fieldnames=fieldnames)
    
    writer.writeheader()
    writer.writerows(clean_rows)

print(f"ETL Complete! Exported {len(clean_rows)} clean orders to clean_orders.csv")