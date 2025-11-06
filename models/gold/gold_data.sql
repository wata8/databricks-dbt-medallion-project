
select year,month,airport,{{ avg(['arr_delay','carrier_delay','weather_delay']) }},
 SUM(arr_flights) AS total_flights,
    SUM(arr_del15) AS delayed_flights,
    ROUND(SUM(arr_del15) / SUM(arr_flights) * 100, 2) AS delay_percent


from {{ source('silver','silver_data') }}
group by year,month,airport
