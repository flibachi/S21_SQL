SELECT (select name from person p where p.id=pv.person_id) AS person_name,  
       (select name from pizzeria p where p.id=pv.pizzeria_id) AS pizzeria_name
FROM (
	SELECT person_id, pizzeria_id, visit_date 
		FROM person_visits pv
		WHERE visit_date between '2022.01.07' and '2022.01.09'
	) AS pv
ORDER BY 1, 2 desc;
