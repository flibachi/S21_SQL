WITH diff AS(
    SELECT id AS menu_id
    FROM menu
    EXCEPT
    SELECT menu_id
    FROM person_order
    ORDER BY menu_id
    )

SELECT m.pizza_name, m.price, pz.name AS pizzeria_name
FROM diff d
    JOIN menu m ON d.menu_id=m.id
    JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY 1, 2, 3
