-- Problem: Primary Department for Each Employee
-- Platform: LeetCode #1789
-- Link: https://leetcode.com/problems/primary-department-for-each-employee/
-- Difficulty: Easy
-- Topic: Aggregate function
--
-- Approach: count no. of departments of all employee and then select employee_id,
-- department either whose no of department = 1 or whose primary_flag='Y'
-- because there can be only one primary flag to YES per employee and if count is 
-- is 1 then it must be selected either YES or No.

WITH cte AS
(
    SELECT *,
           COUNT(*) OVER(PARTITION BY employee_id) AS dept_count
    FROM Employee
)

SELECT employee_id,
       department_id
FROM cte
WHERE primary_flag = 'Y'
   OR dept_count = 1;