USE FoodDeliveryDB;
GO

-- Add a new restaurant that has 0 orders so far
INSERT INTO Restaurants (RestaurantID, RestaurantName, City)
VALUES (5, 'Sweetgreen', 'Boston');
GO

-- 1. LEFT JOIN + ISNULL example
SELECT 
    r.RestaurantName,
    o.OrderID,
    DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) AS DeliveryMinutes,
    case 
        when DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) <= 30 then 'Fast'
        when DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) >= 31 and DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) <= 50 then 'Standard'
        when o.OrderID is null then 'No Orders'
        else 'Delayed'
    end as DeliverySpeed
FROM Restaurants r
LEFT JOIN Orders o 
    ON r.RestaurantID = o.RestaurantID




WITH OrderDurations AS (
    SELECT 
        o.OrderID,
        r.RestaurantName,
        DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) AS DeliveryMinutes,
        o.TipAmount
    FROM Orders o
    INNER JOIN Restaurants r 
        ON o.RestaurantID = r.RestaurantID
)
SELECT 
    OrderID,
    RestaurantName,
    DeliveryMinutes,
    CASE 
        WHEN DeliveryMinutes <= 30 THEN 'Fast'
        WHEN DeliveryMinutes <= 50 THEN 'Standard'
        ELSE 'Delayed'
    END AS DeliverySpeed
FROM OrderDurations;

