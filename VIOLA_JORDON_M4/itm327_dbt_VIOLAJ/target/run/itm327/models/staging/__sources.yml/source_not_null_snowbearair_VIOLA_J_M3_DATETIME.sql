select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select DATETIME
from PROJECT_DB.RAW.VIOLA_J_M3
where DATETIME is null



      
    ) dbt_internal_test