-- Problem: Department Top Three Salaries
-- Platform: LeetCode #185
-- Link: https://leetcode.com/problems/department-top-three-salaries/
-- Difficulty: Hard
-- Topic: Windows Functions
--
-- Approach: Use Dense_Rank() windows function to rank the salaries in descending 
-- order by partitioning based on departmentId and select rows whose rank is less 
-- than equal to 3 and then join with department table to select the department 
-- name in ans.


WITH cte AS(
SELECT e.departmentId, e.name, e.salary
FROM (
    SELECT *,DENSE_RANK() OVER(
                            PARTITION BY departmentId
                            ORDER BY salary DESC) As rn
    FROM employee                        
) AS e
WHERE e.rn<=3
)
SELECT d.name As Department,e.name AS Employee, e.salary as Salary
FROM cte AS e
JOIN department d
ON e.departmentId = d.id
;