
    
    

select
    ID as unique_field,
    count(*) as n_records

from PROJECT_DB.RAW.VIOLA_J_M2
where ID is not null
group by ID
having count(*) > 1


