with latestorder as (
    select OrderID ,RestaurantID , BillAmount ,IngestedAt,
    row_number() over( partition by OrderID order by IngestedAt desc) as rn
     from Staging_Orders )



select OrderID, RestaurantID, BillAmount, IngestedAt
from latestorder where rn = 1


