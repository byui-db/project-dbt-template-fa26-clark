
  create or replace   view PROJECT_DB.STAGING.raw_weather_VIOLA_J
  
   as (
    -- TODO: Update the source table name to match your prefix (e.g., SMITHJ_WEATHER)
select 
"date"::DATE AS WEATHER_DATE,
UPPER(TRIM("city")) AS CITY,
"max_temp" :: NUMBER (4,1) AS MAX_TEMP_C,
"min_temp"::NUMBER(4,1) AS MIN_TEMP_C,
("max_temp" - "min_temp")::NUMBER (4,1) AS TEMP_VARIATION_C,
coalesce("precip",0)::NUMBER(4,1) AS PRECIPITATION,
coalesce("max_wind",0)::NUMBER(4,1) AS MAX_WIND_KMH,
"max_gust"::NUMBER(4,1) AS MAX_GUST_KMH,
"wind_dif"::NUMBER(4,1) AS WIND_DIFFERENCE_KMH,
"Sun_Time"::NUMBER (4,2) AS SUN_TIME_C

from PROJECT_DB.RAW.VIOLA_J_M1
WHERE "city" IS NOT NULL AND "date" IS NOT NULL
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY city, "date"
    ORDER BY "date" DESC
) = 1
  );

