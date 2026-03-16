BEGIN TRANSACTION;

-- (Kaggle Extracted database)

-- 1. Importing the data 

.mode csv

.output reporte_final_marketing.csv

SELECT 
    c.channel_name, 
    m.region, 
    ROUND(AVG((m.clv - m.ad_spend) / m.ad_spend), 2) AS ROI
FROM marketing_final m 
JOIN channels c ON m.channel_id = c.channel_id 
GROUP BY 1, 2;

.output stdout


-- 2. Master channel table creation
CREATE TABLE channels (
    channel_id INTEGER PRIMARY KEY AUTOINCREMENT,
    channel_name TEXT UNIQUE
);


-- 3. Content for analisis table creation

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

--is used AS SELECT because original data were givin formatting issues.   

4. -- COUNT by region 
SELECT 
    COUNT(id) AS total_registros,
    region AS region_analizada
FROM marketing_final
GROUP BY region;

--Noting errors that need correction in North.

5.-- Launched a correction on North
 
UPDATE marketing_final
SET region = CASE 
    -- Buscamos cualquier cosa que empiece por 'Nor' (ignorando mayúsculas/minúsculas)
    WHEN region LIKE 'Nor%'   THEN 'North'
    WHEN region LIKE 'nor%'   THEN 'North'
    WHEN region = 'Nort'      THEN 'North'
    WHEN region = 'region'    THEN 'Unknown'
    ELSE region 
END;

6. -- trying to do a ROI calculation but...

SELECT 
    c.channel_name AS Canal,
    m.region AS Region,
    ROUND(AVG((m.clv - m.ad_spend) / m.ad_spend), 2) AS ROI_Promedio
FROM marketing_final AS m
JOIN channels AS c ON m.channel_id = c.channel_id
GROUP BY Canal, Region
ORDER BY ROI_Promedio DESC;

-- the channel, Social Media were all over the place so, need correction first.

7.-- Trying with and UPDATE

UPDATE channels
SET channel_name = CASE 
    WHEN channel_name LIKE 'Soc%'          THEN 'Social Media'
    WHEN channel_name LIKE 'social%'       THEN 'Social Media'
    WHEN channel_name = 'Social_Media'     THEN 'Social Media'
    WHEN channel_name = 'SocialMedia'      THEN 'Social Media'
    WHEN channel_name = 'social Media'     THEN 'Social Media'
    ELSE channel_name 
END;

-- But it failed cause "UNIQUE constraint failed" Social Media already exist.
8.  -- So we check the id of social media

SELECT channel_id, channel_name FROM channels WHERE channel_name = 'Social Media';

-- it gave us id = 1 so we use this 

UPDATE marketing_final
SET channel_id = 1
WHERE channel_id IN (
    SELECT channel_id FROM channels 
    WHERE channel_name LIKE 'Soc%' 
       OR channel_name LIKE 'social%'
       OR channel_name = 'Social_Media'
);

9.  -- And DELETE the other names

DELETE FROM channels 
WHERE channel_name != 'Social Media' 
  AND (channel_name LIKE 'Soc%' 
       OR channel_name LIKE 'social%' 
       OR channel_name = 'Social_Media');

10.  -- Showing the normalized results

SELECT 
    c.channel_name AS canal_limpio,
    COUNT(m.id) AS total_registros,
    ROUND(AVG(m.clv), 2) AS clv_promedio
FROM marketing_final AS m
JOIN channels AS c ON m.channel_id = c.channel_id
GROUP BY c.channel_name
ORDER BY total_registros DESC;


11. -- Configuring OUTPUT to CSV

.headers on
.mode csv
.output reporte_ROI_marketing.csv

12. -- Executing ROI consult

SELECT 
    c.channel_name AS Canal,
    m.region AS Region,
    ROUND(AVG((m.clv - m.ad_spend) / m.ad_spend), 2) AS ROI_Promedio
FROM marketing_final AS m
JOIN channels AS c ON m.channel_id = c.channel_id
GROUP BY Canal, Region
ORDER BY ROI_Promedio DESC;



13. -- Closing the file

.output stdout

COMMIT;

