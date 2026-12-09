
  
    

        create or replace transient table PROJECT_DB.MODELED.stock_news_daily_VIOLA_J
         as
        (-- ============================================================
-- stock_news_daily
-- DA Mart: daily stock performance enriched with news coverage
-- Grain: SYMBOL + TRADE_DATE
-- Sources: PROJECT_DB.MODELED.fct_daily_stocks_VIOLA_J, PROJECT_DB.MODELED.dim_news_VIOLA_J,
--          PROJECT_DB.MODELED.dim_symbols_VIOLA_J, PROJECT_DB.MODELED.dim_date_VIOLA_J
-- Client: Data Analyst — queried in SQL and BI tools
-- ============================================================
--
-- This mart answers: "What happened in the market yesterday,
-- was it news-driven, and where does each stock sit relative
-- to its historical performance?"
--
-- COLUMNS TO BUILD:
--
--   From fct_daily_stocks:
--     SYMBOL, TRADE_DATE
--     OPEN, HIGH, LOW, CLOSE, VOLUME
--     DAILY_RANGE, DAILY_CHANGE, PCT_CHANGE, DIRECTION
--
--   From dim_news (aggregated to SYMBOL + DATE grain in a CTE):
--     NEWS_ARTICLE_COUNT  — total articles for this symbol today
--     HEADLINES           — all headlines concatenated as a string
--
--   From dim_symbols (joined on SYMBOL):
--     ALL_TIME_HIGH, ALL_TIME_LOW, AVG_CLOSE_PRICE
--
--   Calculated in this mart:
--     PCT_FROM_ATH  — how far today's close is from the all-time high
--                     always zero or negative — a singular test in
--                     Sprint 6 will verify this
--
-- GRAIN HINT:
--   dim_news is at article grain — one row per article.
--   You must aggregate it to SYMBOL + DATE grain in a CTE
--   before joining to fct_daily_stocks.
--   See models/marts/README.md for the CTE pattern.
--
-- JOIN HINT:
--   Use LEFT JOINs so stocks with no news that day and symbols
--   with no dimension record are not dropped from your results.
--
-- ============================================================

-- TODO: Write your CTEs and SELECT statement below
WITH news_table AS (select  SYMBOL, DATE_KEY, COUNT(*) AS NEWS_ARTICLE_COUNT, LISTAGG(HEADLINE, '|') AS HEADLINES
FROM PROJECT_DB.MODELED.dim_news_VIOLA_J
GROUP BY SYMBOL, DATE_KEY)

SELECT fds.SYMBOL, fds.TRADE_DATE, fds.OPEN, fds.HIGH, fds.LOW, fds.CLOSE, fds.VOLUME, fds.DAILY_RANGE, fds.DAILY_CHANGE, fds.PCT_CHANGE, fds.DIRECTION, coalesce(nt.NEWS_ARTICLE_COUNT,0) AS NEWS_ARTICLE_COUNT, nt.HEADLINES, ds.ALL_TIME_LOW, ds.AVG_CLOSE_PRICE, ds.ALL_TIME_HIGH, 100 * fds.CLOSE / NULLIF(ds.ALL_TIME_HIGH, 0) - 100 AS PCT_FROM_ATH
FROM PROJECT_DB.MODELED.fct_daily_stocks_VIOLA_J AS fds
LEFT JOIN news_table AS nt ON fds.TRADE_DATE = nt.DATE_KEY AND fds.SYMBOL = nt.SYMBOL 
LEFT JOIN PROJECT_DB.MODELED.dim_symbols_VIOLA_J AS ds ON ds.SYMBOL = fds.SYMBOL
        );
      
  