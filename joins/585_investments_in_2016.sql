-- Problem: Investments in 2016
-- Platform: LeetCode #585
-- Link: https://leetcode.com/problems/investments-in-2016/
-- Difficulty: Medium
-- Topic: Joins & CTE

WITH repeated_tiv AS (
    SELECT tiv_2015
    FROM insurance
    GROUP BY tiv_2015
    HAVING COUNT(*) > 1
),
unique_location AS (
    SELECT lat, lon
    FROM insurance
    GROUP BY lat, lon
    HAVING COUNT(*) = 1
)
SELECT ROUND(SUM(i.tiv_2016), 2) AS tiv_2016
FROM insurance i
JOIN repeated_tiv t
    ON i.tiv_2015 = t.tiv_2015
JOIN unique_location l
    ON i.lat = l.lat AND i.lon = l.lon;