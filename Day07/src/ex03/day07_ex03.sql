SELECT visits.name, coalesce(visits.count, 0) + coalesce(orders.count, 0) AS total_count 
FROM
 	(SELECT pz.name, COUNT (*) as count
    FROM person_visits pv
      JOIN pizzeria pz On pz.id = pv.pizzeria_id
    GROUP BY pz.name
    ORDER BY 2) AS visits 

    full join
    
    (SELECT pz.name, COUNT (*) as count
    FROM person_order po
      JOIN menu m ON m.id = po.menu_id
      JOIN pizzeria pz On pz.id = m.pizzeria_id
    GROUP BY pz.name
    ORDER BY 2) AS orders ON visits.name = orders.name
ORDER BY 2 DESC, 1