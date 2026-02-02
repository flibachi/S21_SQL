SELECT m.pizza_name, 
	   piz.name as pizzeria_name, 
	   m.price
FROM pizzeria piz
JOIN menu m
	ON piz.id = m.pizzeria_id
WHERE (pizza_name = 'mushroom pizza' OR pizza_name = 'pepperoni pizza') 
ORDER BY 1, 2
