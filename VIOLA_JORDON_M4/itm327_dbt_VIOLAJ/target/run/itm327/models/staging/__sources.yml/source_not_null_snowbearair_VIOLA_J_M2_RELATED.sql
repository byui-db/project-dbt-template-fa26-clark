select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select RELATED
from PROJECT_DB.RAW.VIOLA_J_M2
where RELATED is null



      
    ) dbt_internal_test