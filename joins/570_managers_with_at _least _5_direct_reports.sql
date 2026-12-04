-- Problem: Managers with at Least 5 Direct Reports
-- Platform: LeetCode #570
-- Link: https://leetcode.com/problems/managers-with-at-least-5-direct-reports/
-- Difficulty: Medium
-- Topic: Windows Self Join
--
-- Approach: use self join to join the employee table on id with manager_id
-- and group based on distinct id of employees table and select name whose 
-- employee count is greater or equal to 5.

SELECT e1.name
FROM employee e1
JOIN employee e2
ON e1.id=e2.managerId
GROUP BY e2.managerId
HAVING COUNT(distinct e2.id)>=5;