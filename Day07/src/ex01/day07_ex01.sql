SELECT p.name, t.count_of_visits FROM(
    SELECT person_id, COUNT(*) AS count_of_visits
    FROM person_visits pv
    GROUP BY pv.person_id) AS t
JOIN person p ON t.person_id = p.id
ORDER BY 2 DESC, 1
LIMIT 4

