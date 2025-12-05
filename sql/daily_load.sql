
-- ============================================================
-- 1. DELETE OLD FACT DATA FOR DATE RANGE
-- ============================================================
-- DELETE FROM ads_fact
-- WHERE ad_date BETWEEN :start_date AND :end_date;
    
DELETE FROM ads_fact
WHERE time_key BETWEEN (SELECT min(time_key) FROM stg_google_ads) AND (SELECT max(time_key)  FROM stg_google_ads);


-- ============================================================
-- 2. INSERT NEW CAMPAIGNS
-- ============================================================
INSERT INTO campaigns (campaign_name, location)
SELECT DISTINCT s.campaign_name, s.location
FROM stg_google_ads s
LEFT JOIN campaigns c
    ON s.campaign_name = c.campaign_name
   AND s.location = c.location
WHERE time_key BETWEEN (SELECT min(time_key) FROM stg_google_ads ) AND (SELECT max(time_key) FROM stg_google_ads )
AND c.campaign_id IS NULL;

-- ============================================================
-- 3. INSERT NEW KEYWORDS
-- ============================================================
INSERT INTO keywords (keyword)
SELECT DISTINCT s.keyword
FROM stg_google_ads s
LEFT JOIN keywords k
    ON s.keyword = k.keyword
WHERE time_key BETWEEN (SELECT min(time_key) FROM stg_google_ads ) AND (SELECT max(time_key) FROM stg_google_ads )
AND k.keyword_id IS NULL;


-- ============================================================
-- 4. INSERT FACT DATA (ads_fact)
-- ============================================================
INSERT INTO ads_fact (
    ad_id,
    campaign_id,
    keyword_id,
    ad_date,
    device,
    clicks,
    impressions,
    cost,
    leads,
    conversions,
    conversion_rate,
    sale_amount,
    time_key
)
SELECT
    s.ad_id,
    c.campaign_id,
    k.keyword_id,
    s.ad_date,
    s.device,
    s.clicks,
    s.impressions,
    s.cost,
    s.leads,
    s.conversions,
    s.conversion_rate,
    s.sale_amount,
    s.time_key
FROM stg_google_ads s
JOIN campaigns c
    ON s.campaign_name = c.campaign_name
   AND s.location = c.location
JOIN keywords k
    ON s.keyword = k.keyword
WHERE time_key BETWEEN (SELECT min(time_key) FROM stg_google_ads ) AND (SELECT max(time_key) FROM stg_google_ads );


-- =====================================================================
-- COMPLETED SUCCESSFULLY
-- =====================================================================
