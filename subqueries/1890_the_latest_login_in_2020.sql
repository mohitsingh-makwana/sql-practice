-- Problem: The Latest Login in 2020
-- Platform: LeetCode #1890
-- Link: https://leetcode.com/problems/the-latest-login-in-2020/
-- Difficulty: Easy
-- Topic: Subqueries & Aggregate
--
-- Approach: First use subquery to extract year from time_stamp and then 
-- select user_id and max time_stamp as last stamp where year=2020 using group by.

SELECT l.user_id,MAX(l.time_stamp) as last_stamp
FROM (
    SELECT *,DATE_FORMAT(time_stamp,'%Y') AS year
    FROM logins
) AS l
WHERE l.year='2020'
GROUP By l.user_id;