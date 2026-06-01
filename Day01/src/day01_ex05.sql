SELECT p.id AS "person.id", p.name AS "person_name", p.age "age", p.gender "gender", p.address "address",
		pizz.id AS "pizzeria.id", pizz.name AS "pizzeria.name", pizz.rating AS "rating"
FROM person p, pizzeria pizz
ORDER BY p.id, pizz.id