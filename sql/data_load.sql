SET GLOBAL local_infile=1;

SET GLOBAL sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));
TRUNCATE TABLE stg_google_ads;

/* ---------------------------------------------------------
   5. LOAD CSV INTO STAGING TABLE
   Put file at: /var/lib/mysql-files/google_ads.csv
--------------------------------------------------------- */

/*LOAD DATA INFILE '/home/ashwini/Documents/My_Projects/google_ads_etl/data/analytics/ads_analytics.csv'
INTO TABLE stg_google_ads
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n' 
IGNORE 1 ROWS (
    @col1, @col2, @col3, @col4, @col5, @col6, @col7, @col8, @col9, @col10,
    @col11, @col12, @col13, @col14, @col15
) Set
   ad_id = @col1,
   campaign_name = @col2,
   clicks = @col3,
   impressions = @col4,
   cost = @col5,
   leads = @col6,
   conversions = @col7,
   conversion_rate = @col8,
   sale_amount = @col9,
   ad_date = @col10,
   location = @col11,
   device = @col12,
   keyword = @col13,
   time_key = @col14,
   accounting_key = @col15;*/

LOAD DATA LOCAL INFILE '/home/ashwini/Documents/My_Projects/google_ads_etl/data/analytics/ads_analytics.csv'
INTO TABLE stg_google_ads
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(ad_id, campaign_name, clicks, impressions, cost, leads, conversions,
 conversion_rate, sale_amount, ad_date, location, device, keyword,
 time_key, accounting_key);

/* ---------------------------------------------------------
   6. DELETE OLD DATA FROM FACT TABLE
   Delete based on time_key range present in staging
--------------------------------------------------------- */
DELETE f
FROM fact_google_ads f
JOIN (
    SELECT DISTINCT time_key
    FROM stg_google_ads
) s
ON f.time_key = s.time_key;


/* ---------------------------------------------------------
   7. INSERT CLEAN DATA INTO FINAL TABLE
--------------------------------------------------------- */
INSERT INTO fact_google_ads (
    ad_id, campaign_name, clicks, impressions, cost,
    leads, conversions, conversion_rate, sale_amount,
    ad_date, location, device, keyword, time_key, accounting_key
)
SELECT
    ad_id,
    campaign_name,
    COALESCE(clicks, 0),
    COALESCE(impressions, 0),
    COALESCE(cost, 0),
    COALESCE(leads, 0),
    COALESCE(conversions, 0),
    COALESCE(conversion_rate, 0),
    COALESCE(sale_amount, 0),
    ad_date,
    location,
    device,
    keyword,
    time_key,
    accounting_key
FROM stg_google_ads;


/* ---------------------------------------------------------
   8. OPTIONAL: TRUNCATE STAGING AFTER LOAD
--------------------------------------------------------- */
-- TRUNCATE TABLE stg_google_ads;
