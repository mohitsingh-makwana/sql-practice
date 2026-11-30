-- Problem: Customers Who Never Order
-- Platform: LeetCode #183
-- Link: https://leetcode.com/problems/customers-who-never-order/
-- Difficulty: Easy
-- Topic: Subqueries, Aggregate 
--
-- Approach: group the table according to the numbers and select whose count is 1,
-- and then select maximum number from it.

SELECT MAX(n.num) as num
FROM(
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*)=1) as n;