raw_orders = [
    {"order_id": 101, "restaurant": "Shake Shack", "bill": 28.50, "tip": 5.00},
    {"order_id": 102, "restaurant": "Joe's Pizza", "bill": 22.00, "tip": 0.00},
    {"order_id": 103, "restaurant": "In-N-Out Burger", "bill": 34.75, "tip": 7.50}
]

print("Orders with tips > $0:")
for order in raw_orders:
    if order["tip"] > 0:
        total = order["bill"] + order["tip"]
        print(f"Order #{order['order_id']} ({order['restaurant']}): Total = ${total:.2f}")
