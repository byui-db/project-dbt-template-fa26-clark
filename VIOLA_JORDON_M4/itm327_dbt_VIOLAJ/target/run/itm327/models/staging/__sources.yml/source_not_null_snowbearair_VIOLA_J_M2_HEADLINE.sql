select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select HEADLINE
from PROJECT_DB.RAW.VIOLA_J_M2
where HEADLINE is null



      
    ) dbt_internal_test