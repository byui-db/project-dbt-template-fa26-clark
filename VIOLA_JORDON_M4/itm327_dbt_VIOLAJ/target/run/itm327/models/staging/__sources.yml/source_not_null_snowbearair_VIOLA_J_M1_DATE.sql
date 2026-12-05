select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select DATE
from PROJECT_DB.RAW.VIOLA_J_M1
where DATE is null



      
    ) dbt_internal_test