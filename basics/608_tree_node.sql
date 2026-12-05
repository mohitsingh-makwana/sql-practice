-- Problem: Tree Node
-- Platform: LeetCode #608
-- Link: https://leetcode.com/problems/tree-node/
-- Difficulty: Medium
-- Topic: cte


WITH root AS(
    SELECT id, 'Root' AS type
    FROM tree
    WHERE p_id IS NULL
),
mid AS (
    SELECT DISTINCT p_id AS id
    FROM tree
    WHERE p_id IS NOT NULL
    AND p_id != (SELECT id FROM root)
),
leaf AS (
    SELECT id,'Leaf' AS type
    FROM tree
    WHERE id NOT IN(SELECT id FROM mid)
    AND id != (SELECT id FROM root)
)
SELECT * FROM root
UNION 
SELECT DISTINCT id,'Inner' AS type FROM mid
UNION
SELECT * FROM leaf;

