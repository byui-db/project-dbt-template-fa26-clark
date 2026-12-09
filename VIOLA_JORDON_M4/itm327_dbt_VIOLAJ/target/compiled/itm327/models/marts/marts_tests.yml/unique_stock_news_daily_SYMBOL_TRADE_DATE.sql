
    
    

select
    SYMBOL || '|' || TRADE_DATE as unique_field,
    count(*) as n_records

from PROJECT_DB.MODELED.stock_news_daily_VIOLA_J
where SYMBOL || '|' || TRADE_DATE is not null
group by SYMBOL || '|' || TRADE_DATE
having count(*) > 1


