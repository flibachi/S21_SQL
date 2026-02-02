SELECT * 
FROM (
	SELECT po.order_date AS action_date, p.name AS person_name
	FROM person_order po, person p
	WHERE po.person_id=p.id
	INTERSECT
	SELECT pv.visit_date AS action_date, p.name AS person_name
	FROM person_visits pv, person p
	WHERE pv.person_id=p.id
	) AS dates
ORDER BY action_date ASC, person_name DESC;