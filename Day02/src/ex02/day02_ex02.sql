SELECT coalesce(p.name,'-') AS person_name,
       pv.visit_date		 AS	visit_date,
       coalesce(piz.name, '-') AS pizzeria_name
FROM (SELECT *
      FROM person_visits
      WHERE visit_date BETWEEN '2022-01-01' AND '2022-01-03') pv
        FULL JOIN pizzeria piz ON pv.pizzeria_id=piz.id
        FULL JOIN person p ON pv.person_id=p.id
ORDER BY 1,2,3