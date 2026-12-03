select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select WEATHER_DATE
from PROJECT_DB.STAGING.raw_weather_VIOLA_J
where WEATHER_DATE is null



      
    ) dbt_internal_test