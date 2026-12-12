select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select "city"
from PROJECT_DB.RAW.VIOLA_J_M1
where "city" is null



      
    ) dbt_internal_test