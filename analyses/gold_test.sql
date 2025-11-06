select year,month,airport,{{ avg(['arr_delay','carrier_delay','weather_delay']) }}

from {{ source('silver','silver_data') }}
group by year,month,airport