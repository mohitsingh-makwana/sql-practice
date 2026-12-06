-- Problem: Market Analysis I
-- Platform: LeetCode #1158
-- Link: https://leetcode.com/problems/market-analysis-i/
-- Difficulty: Medium
-- Topic: cte & Joins

-- Logic: first group the data based on buyer and count where year is 2019
--        and then join the data with users table but keep all the users
--        whether they bought any product or not by using the left or right join
--        as i used right outer join.

WITH yearly_data AS(
    SELECT *, DATE_FORMAT(order_date,'%Y') as years
    FROM orders
),
order_data AS(
    SELECT y.buyer_id,COUNT(
    CASE WHEN y.years=2019 THEN 1 END
) as orders_in_2019
FROM yearly_data y
GROUP BY buyer_id
)
SELECT u.user_id AS buyer_id,u.join_date,COALESCE(o.orders_in_2019,0) AS orders_in_2019 
FROM order_data o
RIGHT JOIN users u
ON u.user_id=o.buyer_id;
