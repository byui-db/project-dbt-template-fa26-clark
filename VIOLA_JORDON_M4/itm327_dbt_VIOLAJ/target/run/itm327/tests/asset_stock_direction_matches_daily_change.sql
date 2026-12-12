select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      SELECT SYMBOL, TRADE_DATE, DAILY_CHANGE, DIRECTION
FROM PROJECT_DB.MODELED.fct_daily_stocks_VIOLA_J
WHERE DIRECTION IS DISTINCT FROM CASE 
    WHEN DAILY_CHANGE > 0 THEN 'UP'
    WHEN DAILY_CHANGE < 0 THEN 'DOWN'
    WHEN DAILY_CHANGE = 0 THEN 'FLAT'
    ELSE NULL
END
      
    ) dbt_internal_test