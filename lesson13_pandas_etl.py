import pandas as pd

# 1. EXTRACT: Read the CSV you generated in Lesson 2 directly into a DataFrame
df = pd.read_csv("clean_orders.csv")

print("--- Raw DataFrame ---")
print(df)

# 2. TRANSFORM: Add a new column across ALL rows at once (no for-loop needed!)
df["TipPercentage"] = (df["TipAmount"] / df["BillAmount"]) * 100

# Filter rows where TotalAmount > 40
high_value_df = df[df["TotalAmount"] > 40]

print("\n--- High Value Orders (> $40) ---")
print(high_value_df)

print("\n--- Revenue by City ---")
print(df.groupby("City")["TotalAmount"].sum())

# 3. LOAD: Save to a new CSV
high_value_df.to_csv("high_value_orders.csv", index=False)