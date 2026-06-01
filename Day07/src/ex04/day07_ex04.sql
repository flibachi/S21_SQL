SELECT p.name, count(*) as count_of_visits from person_visits pv
  JOIN person p ON p.id =  pv.person_id
GROUP BY p.name
HAVING COUNT (*) > 3