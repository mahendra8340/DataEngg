use FoodDeliveryDB

USE FoodDeliveryDB;
GO

SELECT 
    o.OrderID,
    r.RestaurantName,
    r.City,
    DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) AS DeliveryMinutes,
    o.TipAmount
FROM Orders o
INNER JOIN Restaurants r 
    ON o.RestaurantID = r.RestaurantID
where DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) > 30 and o.TipAmount>0