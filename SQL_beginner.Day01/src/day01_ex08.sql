SELECT po.order_date, concat(p.name, ' (age:', p.age,')') 
AS person_information
FROM person_order po 
NATURAL JOIN (SELECT p.id AS person_id, p.name, p,age FROM person p) p
ORDER BY 1 ASC, 2 ASC