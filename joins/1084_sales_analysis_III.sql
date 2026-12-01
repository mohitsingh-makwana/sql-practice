-- Problem: Sales Analysis III
-- Platform: LeetCode #1084
-- Link: https://leetcode.com/problems/sales-analysis-iii
-- Difficulty: Easy
-- Topic: Joins
--
-- Approach: Select the product id, product name by joining the product and sales table
-- to keep the product which are sold and also use subquery to select the product id
-- which are not sold in this particular range so that we can select the product id which 
--  are not in subquery.

SELECT DISTINCT p.product_id ,p.product_name
FROM product p
JOIN sales s
ON p.product_id=s.product_id
WHERE p.product_id NOT IN(
    SELECT DISTINCT product_id 
    FROM sales 
    WHERE sale_date NOT BETWEEN '2019-01-01' AND '2019-04-01'
    );
