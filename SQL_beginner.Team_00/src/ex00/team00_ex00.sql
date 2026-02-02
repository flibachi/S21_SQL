CREATE TABLE IF NOT EXISTS nodes (
point1 VARCHAR,
point2 VARCHAR,
cost INTEGER 
);

INSERT INTO nodes (point1, point2, cost) VALUES
('a','b',10),
('b','a',10),
('a','c',15),
('c','a',15),
('a','d',20),
('d','a',20),
('b','c',35),
('c','b',35),
('b','d',25),
('d','b',25),
('c','d',30),
('d','c',30);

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

ORDER BY 1,2


