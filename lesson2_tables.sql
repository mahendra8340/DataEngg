CREATE DATABASE FoodDeliveryDB;
GO

USE FoodDeliveryDB;
GO


CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    RestaurantID INT,
    OrderTime DATETIME,
    DeliveryTime DATETIME,
    BillAmount DECIMAL(10, 2),
    TipAmount DECIMAL(10, 2)
);

create table DeliveryPartners(
    PartnerID INT PRIMARY KEY,
    PartnerName VARCHAR(100),
    VehicleType  VARCHAR(20)
)



