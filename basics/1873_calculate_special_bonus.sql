-- Problem: Calculate Special Bonus
-- Platform: LeetCode #1873
-- Link: https://leetcode.com/problems/calculate-special-bonus/
-- Difficulty: Easy
-- Topic: Basics
--
-- Approach: select the employee_id and use IF() where if name not starts
-- with 'M' and and employee_id is odd then put the salary as it is else 0 
-- if condition is false.

SELECT employee_id,IF(name NOT LIKE 'M%' AND employee_id%2=1,salary,0) AS bonus
FROM employees
ORDER BY employee_id;