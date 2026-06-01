SELECT DISTINCT p.name 
FROM person_order po
	join person p ON p.id = po.person_id
ORDER BY 1