CREATE DATABASE test_task_final;
select * from audience_data;

# 1. MAU

SELECT COUNT(DISTINCT user_id) AS MAU
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30';

# 2. DAU

SELECT ROUND(AVG(daily_users)) AS average_DAU
FROM (
    SELECT date, COUNT(DISTINCT user_id) AS daily_users
    FROM audience_data
    GROUP BY date
) AS daily_counts;

# 3. Retention Rate

SELECT 
    (COUNT(DISTINCT r.user_id) / COUNT(DISTINCT i.user_id)) * 100 AS retention_day_1
FROM 
    -- Пользователи, пришедшие 1 ноября
    (SELECT DISTINCT user_id FROM audience_data WHERE date = '2023-11-01') i
LEFT JOIN 
    -- Те же пользователи, но вернувшиеся 2 ноября
    (SELECT DISTINCT user_id FROM audience_data WHERE date = '2023-11-02') r 
ON i.user_id = r.user_id;

# 5. 

SELECT 
    (COUNT(DISTINCT CASE WHEN view_adverts > 0 THEN user_id END) * 100.0 / 
     COUNT(DISTINCT user_id)) AS user_conversion_rate
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30';

# 6.

SELECT
	ROUND(SUM(view_adverts) / COUNT(DISTINCT user_id), 1) as avg_views_per_user
FROM audience_data
WHERE date BETWEEN '2023-11-01' AND '2023-11-30';
