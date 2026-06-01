SELECT pz.name,
       COUNT(*)                  AS count_of_orders,
       ROUND(AVG(m.price), 2) AS average_price,
       MAX(m.price)              max_price,
       MIN(m.price)              min_price
FROM person_order po
         JOIN menu m ON m.id = po.menu_id
         JOIN pizzeria pz ON pz.id = m.pizzeria_id
GROUP BY pz.name
ORDER BY name;