USE FoodDeliveryDB;
GO

SELECT 
    
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.BillAmount) AS TotalRevenue,
    AVG(DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime)) AS AvgDeliveryMins,
    r.City,
    SUM(o.TipAmount) AS TotalTips
FROM Restaurants r
INNER JOIN Orders o 
    ON r.RestaurantID = o.RestaurantID
GROUP BY  r.City
having SUM(o.BillAmount) > 40