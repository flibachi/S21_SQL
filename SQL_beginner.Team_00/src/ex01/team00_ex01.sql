WITH RECURSIVE trip AS (
SELECT point1, point2, 
cost, point1 AS tour
FROM nodes 
WHERE point1 = 'a'

UNION

SELECT t.point2, n.point2, 
t.cost + n.cost, 
CONCAT(t.tour, ',', n.point1) AS tour
FROM trip t
JOIN nodes n ON t.point2 = n.point1
WHERE tour NOT LIKE CONCAT('%', n.point1, '%')
), 
paths AS (
SELECT cost AS total_cost, 
CONCAT('{', tour, ',', point2, '}') AS tour
FROM trip
WHERE LENGTH(tour) = 7 AND point2 = 'a'
)

SELECT * 
FROM paths
WHERE total_cost = (SELECT MIN(total_cost) FROM paths)

UNION ALL

SELECT * 
FROM paths
WHERE total_cost = (SELECT MAX(total_cost) FROM paths)

ORDER BY 1,2