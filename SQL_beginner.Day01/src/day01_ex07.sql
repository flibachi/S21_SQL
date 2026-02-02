SELECT po.order_date, concat(p.name, ' (age:', p.age,')') 
AS person_information
FROM person_order po 
JOIN person p ON po.person_id=p.id
ORDER BY 1 ASC, 2 ASC