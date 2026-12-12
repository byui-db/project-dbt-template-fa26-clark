
    
    

select
    CITY || '|' || WEATHER_DATE as unique_field,
    count(*) as n_records

from PROJECT_DB.MODELED.raw_weather_VIOLA_J
where CITY || '|' || WEATHER_DATE is not null
group by CITY || '|' || WEATHER_DATE
having count(*) > 1


