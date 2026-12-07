USE FoodDeliveryDB;
GO



INSERT INTO Restaurants (RestaurantID, RestaurantName, City)
VALUES 
(1, 'Shake Shack', 'New York'),
(2, 'Joe''s Pizza', 'New York'),
(3, 'In-N-Out Burger', 'Los Angeles'),
(4, 'Portillo''s', 'Chicago');

INSERT INTO Orders (OrderID, RestaurantID, OrderTime, DeliveryTime, BillAmount, TipAmount)
VALUES
(101, 1, '2026-12-06 13:00:00', '2026-12-06 13:25:00', 28.50, 5.00),
(102, 2, '2026-12-06 13:15:00', '2026-12-06 14:10:00', 22.00, 0.00),
(103, 3, '2026-12-06 20:00:00', '2026-12-06 21:05:00', 34.75, 7.50),
(104, 1, '2026-12-06 20:30:00', '2026-12-06 21:20:00', 41.00, 4.00),
(105, 4, '2026-12-06 21:00:00', '2026-12-06 21:20:00', 55.00, 12.00);


select * from Restaurants where lower(city)='new york'
select orderid, billamount, tipamount from orders where tipamount > 0 order by 3 desc 