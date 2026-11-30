-- Problem: Bank Account Summary II
-- Platform: LeetCode #1587
-- Link: https://leetcode.com/problems/bank-account-summary-ii
-- Difficulty: Easy
-- Topic: Joins
--
-- Approach: Join the table on the basis of account and then sum the balance name wise  
-- and then select whose balance is greater than 10,000.

WITH cte AS(
    SELECT u.name,SUM(t.amount) as balance
    FROM users u
    JOIN transactions t
    ON u.account=t.account
    GROUP BY u.name)
SELECT * FROM cte where balance>10000;    