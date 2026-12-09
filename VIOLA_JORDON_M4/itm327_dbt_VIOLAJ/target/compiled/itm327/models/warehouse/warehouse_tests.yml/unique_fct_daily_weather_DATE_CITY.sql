
    
    

select
    DATE || '|' || CITY as unique_field,
    count(*) as n_records

from PROJECT_DB.MODELED.fct_daily_weather_VIOLA_J
where DATE || '|' || CITY is not null
group by DATE || '|' || CITY
having count(*) > 1


