CREATE DATABASE IF NOT EXISTS google_ads;
USE google_ads;


CREATE TABLE IF NOT EXISTS stg_google_ads (
    ad_id              VARCHAR(50),
    campaign_name      VARCHAR(255),
    clicks             DECIMAL(10,2),
    impressions        DECIMAL(12,2),
    cost               DECIMAL(12,2),
    leads              INT,
    conversions        INT,
    conversion_rate    DECIMAL(10,4),
    sale_amount        DECIMAL(12,2),
    ad_date            DATE,
    location           VARCHAR(255),
    device             VARCHAR(100),
    keyword            VARCHAR(255),
    time_key           VARCHAR(8),
    accounting_key     VARCHAR(8)
);

CREATE TABLE IF NOT EXISTS fact_google_ads (
    ad_id              VARCHAR(50),
    campaign_name      VARCHAR(255),
    clicks             DECIMAL(10,2),
    impressions        DECIMAL(12,2),
    cost               DECIMAL(12,2),
    leads              INT,
    conversions        INT,
    conversion_rate    DECIMAL(10,4),
    sale_amount        DECIMAL(12,2),
    ad_date            DATE,
    location           VARCHAR(255),
    device             VARCHAR(100),
    keyword            VARCHAR(255),
    time_key           VARCHAR(8),
    accounting_key     VARCHAR(8),
    load_timestamp     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);



/*
CREATE TABLE IF NOT EXISTS dim_date (
  date_id DATE PRIMARY KEY,
  year INT,
  month INT,
  day INT,
  weekday INT
);

CREATE TABLE IF NOT EXISTS dim_campaign (
  campaign_id INT AUTO_INCREMENT PRIMARY KEY,
  campaign_name VARCHAR(255),
  campaign_type VARCHAR(100),
  UNIQUE KEY (campaign_name)
);

CREATE TABLE IF NOT EXISTS dim_device (
  device_id INT AUTO_INCREMENT PRIMARY KEY,
  device_name VARCHAR(50),
  UNIQUE KEY (device_name)
);

CREATE TABLE IF NOT EXISTS fact_ads_performance (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  date_id DATE,
  campaign_id INT,
  device_id INT,
  impressions BIGINT,
  clicks BIGINT,
  cost DECIMAL(18,4),
  conversions INT,
  revenue DECIMAL(18,4), -- if dataset provides sales
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
  FOREIGN KEY (campaign_id) REFERENCES dim_campaign(campaign_id),
  FOREIGN KEY (device_id) REFERENCES dim_device(device_id)
);

*/