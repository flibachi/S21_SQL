SELECT m.pizza_name, p.name
FROM (SELECT * FROM person WHERE person.name IN('Denis', 'Anna')) AS sorted_name
		JOIN person_order po ON sorted_name.id = po.person_id
		JOIN menu m ON po.menu_id = m.id
		JOIN pizzeria p ON m.pizzeria_id = p.id
ORDER BY 1, 2