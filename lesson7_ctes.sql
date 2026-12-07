with OrderMetrics as(
    select r.RestaurantName,o.OrderID, 
    DATEDIFF(MINUTE,o.OrderTime,o.DeliveryTime) as DeliveryMinutes, 
    o.TipAmount
    from 
    orders o, restaurants r
    where o.RestaurantID = r.RestaurantID
)
select RestaurantName,COUNT(OrderID) AS DelayedOrders,AVG(TipAmount) AS AvgTipOnDelayed
 from 
orderMetrics
WHERE DeliveryMinutes > 45
group by RestaurantName