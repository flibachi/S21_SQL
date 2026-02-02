INSERT INTO person_discounts (id, person_id, pizzeria_id, discount)
SELECT 
	ROW_NUMBER() OVER() AS id,
	person_id,
	pizzeria_id,
	CASE WHEN count_order = 1 THEN 10.5
		 WHEN count_order = 2 THEN 22
		 ELSE 30
	END discount
FROM (
		SELECT
			person_id, 
			pizzeria_id, 
			COUNT(*) AS count_order
		FROM person_order po
		  JOIN menu m ON m.id=po.menu_id 
		  JOIN pizzeria pz ON pz.id=m.pizzeria_id
		GROUP BY person_id, pizzeria_id
)