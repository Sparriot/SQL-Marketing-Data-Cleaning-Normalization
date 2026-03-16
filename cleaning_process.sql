BEGIN TRANSACTION;

-- [Kaggle Extracted database]
-- Note: Data was initially imported from a CSV into 'marketing_raw'
.mode csv

-- Create a master table for unique marketing channels
CREATE TABLE IF NOT EXISTS channels (
    channel_id INTEGER PRIMARY KEY AUTOINCREMENT,
    channel_name TEXT UNIQUE
);

-- Populate channels with unique values from the raw data
INSERT OR IGNORE INTO channels (channel_name)
SELECT DISTINCT channel FROM marketing_raw 
WHERE channel IS NOT NULL AND channel != '';


CREATE TABLE marketing_final AS
SELECT 
    m.id, 
    m.region, 
    c.channel_id, 
    m.ad_spend, 
    m.customer_lifetime_value as clv
FROM marketing_raw m
JOIN channels c ON m.channel = c.channel_name
WHERE m.id IS NOT NULL 
  AND m.id != ''
  AND m.customer_lifetime_value != 'NaN';

UPDATE marketing_final
SET region = CASE 
    WHEN region LIKE 'Nor%' THEN 'North'
    WHEN region LIKE 'nor%' THEN 'North'
    WHEN region = 'Nort'   THEN 'North'
    WHEN region = 'region' THEN 'Unknown'
    ELSE region 
END;

-- Re-mapping fact table records to the primary 'Social Media' ID
UPDATE marketing_final
SET channel_id = (SELECT channel_id FROM channels WHERE channel_name = 'Social Media')
WHERE channel_id IN (-- Configuring output to CSV format
.headers on
.mode csv
.output marketing_roi_report.csv

-- Executing the final ROI query
SELECT 
    c.channel_name AS Channel,
    m.region AS Region,
    ROUND(AVG((m.clv - m.ad_spend) / m.ad_spend), 2) AS Avg_ROI
FROM marketing_final AS m
JOIN channels AS c ON m.channel_id = c.channel_id
GROUP BY Channel, Region
ORDER BY Avg_ROI DESC;

-- Closing the session
.output stdout
COMMIT;


    SELECT channel_id FROM channels 
    WHERE channel_name LIKE 'Soc%' 
       OR channel_name LIKE 'social%'
       OR channel_name = 'Social_Media'
);

-- Removing duplicate channel names
DELETE FROM channels 
WHERE channel_name != 'Social Media' 
  AND (channel_name LIKE 'Soc%' 
       OR channel_name LIKE 'social%' 
       OR channel_name = 'Social_Media');


