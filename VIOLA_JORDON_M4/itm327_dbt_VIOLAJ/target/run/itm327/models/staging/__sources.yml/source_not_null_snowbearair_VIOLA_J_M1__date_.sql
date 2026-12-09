select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select "date"
from PROJECT_DB.RAW.VIOLA_J_M1
where "date" is null



      
    ) dbt_internal_test