select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    

select
    CITY || '|' || WEATHER_DATE as unique_field,
    count(*) as n_records

from PROJECT_DB.MODELED.raw_weather_VIOLA_J
where CITY || '|' || WEATHER_DATE is not null
group by CITY || '|' || WEATHER_DATE
having count(*) > 1



      
    ) dbt_internal_test