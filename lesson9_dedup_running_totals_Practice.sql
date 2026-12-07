with latestorder as (
    select orderid,restaurantid, billamount,ingestedat,
    row_number() over( partition by orderid order by ingestedat desc) as rn
     from Staging_Orders )

)

select orderid, restaurantid, billamount, ingestedat
from latestorder where rn = 1
