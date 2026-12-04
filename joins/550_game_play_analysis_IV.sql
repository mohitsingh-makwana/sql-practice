-- Problem: Game Play Analysis IV
-- Platform: LeetCode #550
-- Link: https://leetcode.com/problems/game-play-analysis-iv/
-- Difficulty: Medium
-- Topic: CTE & Join
--
-- Approach: select a table with each player id with its first login date and 
-- join it with  the activity table based on player_id and login date but difference
-- between dates must be only 1 . and then select count of distinct player_id/ count
-- of player_id of activity table

WITH first_login AS (
    SELECT 
        player_id,
        MIN(event_date) AS first_date
    FROM Activity
    GROUP BY player_id
)
SELECT 
    ROUND(
        COUNT(DISTINCT a.player_id) * 1.0 /
        (SELECT COUNT(DISTINCT player_id) FROM Activity),
        2
    ) AS fraction
FROM Activity a
JOIN first_login f
    ON a.player_id = f.player_id
    AND a.event_date = DATE_ADD(f.first_date, INTERVAL 1 DAY);