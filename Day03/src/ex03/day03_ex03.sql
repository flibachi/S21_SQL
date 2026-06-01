WITH
    male as (
        SELECT pz.name as pizzeria_name
        FROM person_visits pv
        JOIN pizzeria pz
            ON pv.pizzeria_id = pz.id
        JOIN person p
            ON pv.person_id = p.id
        WHERE gender = 'male'
    ),

    female as (
        SELECT pz.name as pizzeria_name
        FROM person_visits pv
        JOIN pizzeria pz
            ON pv.pizzeria_id = pz.id
        JOIN person p
            ON pv.person_id = p.id
        WHERE gender = 'female'
    ),

    male_2 as (
        SELECT * FROM male
        EXCEPT ALL
        SELECT * FROM female
    ),

    female_2 as (
        SELECT * FROM female
        EXCEPT ALL
        SELECT * FROM male
    )

SELECT *
FROM male_2
UNION ALL
SELECT *
FROM female_2
ORDER BY 1;