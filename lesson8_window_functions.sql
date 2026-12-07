use FoodDeliveryDB;

with cte as (select r.RestaurantName,
o.OrderID,
o.BillAmount,
row_number() over(partition by r.RestaurantName order by o.BillAmount desc) as order_rank
 from 
restaurants r inner join
orders o on r.RestaurantID = o.RestaurantID
)

select * from cte where order_rank = 1



with fastDelviery as (
    select r.RestaurantName, r.City,o.OrderID, DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) delvieryMinutes,
    row_number() over(partition by r.city order by DATEDIFF(MINUTE, o.OrderTime, o.DeliveryTime) asc) as delivery_rank
    from orders o, restaurants r
    where o.RestaurantID = r.RestaurantID
)

select * from fastDelviery where delivery_rank = 1