USE FoodDeliveryDB;
GO

CREATE TABLE Clean_Orders (
    OrderID INT PRIMARY KEY,
    RestaurantID INT,
    BillAmount DECIMAL(10, 2),
    LastUpdated DATETIME
);

INSERT INTO Clean_Orders VALUES
(101, 1, 28.50, '2026-12-06 13:05:00');
GO

CREATE PROCEDURE usp_SyncCleanOrders
AS
BEGIN
    SET NOCOUNT ON;

    WITH LatestOrders AS (
        SELECT 
            OrderID,
            RestaurantID,
            BillAmount,
            IngestedAt,
            ROW_NUMBER() OVER (
                PARTITION BY OrderID 
                ORDER BY IngestedAt DESC
            ) AS rn
        FROM Staging_Orders
    )
    MERGE Clean_Orders AS target
    USING (SELECT * FROM LatestOrders WHERE rn = 1) AS source
        ON target.OrderID = source.OrderID
    WHEN MATCHED THEN
        UPDATE SET 
            target.BillAmount = source.BillAmount,
            target.LastUpdated = source.IngestedAt
    WHEN NOT MATCHED THEN
        INSERT (OrderID, RestaurantID, BillAmount, LastUpdated)
        VALUES (source.OrderID, source.RestaurantID, source.BillAmount, source.IngestedAt);
END;
GO


EXEC usp_SyncCleanOrders;
SELECT * FROM Clean_Orders;
