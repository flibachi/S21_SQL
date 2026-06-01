(SELECT pz.name, COUNT (*) as count, 'order' as action_type
FROM person_order po
  JOIN menu m ON m.id = po.menu_id
  JOIN pizzeria pz On pz.id = m.pizzeria_id
GROUP BY pz.name
ORDER BY 2 DESC
LIMIT 3)

UNION

(SELECT pz.name, COUNT (*) as count, 'visit' as action_type
FROM person_visits pv
  JOIN pizzeria pz On pz.id = pv.pizzeria_id
GROUP BY pz.name
LIMIT 3)

order by 3, 2 desc