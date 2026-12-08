USE FoodDeliveryDB;
GO

CREATE TABLE CityWeatherLog (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    City VARCHAR(50),
    TemperatureF DECIMAL(5, 2),
    WindSpeedMph DECIMAL(5, 2),
    RecordedAt DATETIME
);