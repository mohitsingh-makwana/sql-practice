-- Problem: 
-- Platform: LeetCode #1393
-- Link: https://leetcode.com/problems/capital-gainloss/
-- Difficulty: Medium
-- Topic: CTE & Aggregate

-- Approach:first i changed the sign of price where operation
-- is Buy and then used the Sum function by grouping based on 
-- stock name.

WITH cte AS (
SELECT stock_name,IF(operation='Buy',price*-1,price) AS amount
FROM stocks
)
SELECT stock_name,SUM(amount) AS capital_gain_loss
FROM cte
GROUP BY stock_name;