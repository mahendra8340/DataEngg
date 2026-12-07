USE FoodDeliveryDB;
GO

-- 1. Cumulative Running Revenue across the day
SELECT 
    OrderID,
    OrderTime,
    BillAmount,
    SUM(BillAmount) OVER (
        ORDER BY OrderTime ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotalRevenue
FROM Orders;


SELECT 
RestaurantID,
    
    BillAmount,
    SUM(BillAmount) OVER (PARTITION BY RestaurantID ORDER BY OrderTime 
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS GrandTotal
FROM Orders;
    
