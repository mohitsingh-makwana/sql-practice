-- Problem: Department Highest Salary
-- Platform: LeetCode #184
-- Link: https://leetcode.com/problems/department-highest-salary/
-- Difficulty: Medium
-- Topic: Windows Function & Join
--
-- Approach: Use Dense_Rank() windows function to rank the salaries in descending 
-- order by partitioning based on departmentId and select rows whose rank is equal 
-- to 1 and then join with department table to select the department name in ans.


WITH cte AS(
SELECT e.departmentId, e.name, e.salary
FROM (
    SELECT *,DENSE_RANK() OVER(
                            PARTITION BY departmentId
                            ORDER BY salary DESC) As rn
    FROM employee                        
) AS e
WHERE e.rn=1
)
SELECT d.name As Department,e.name AS Employee, e.salary as Salary
FROM cte AS e
JOIN department d
ON e.departmentId = d.id
;