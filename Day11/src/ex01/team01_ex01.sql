insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

WITH nearest_rate AS (
    SELECT 
        c.name AS currency_name, 
        b.money,
		b.user_id,
        b.updated AS balance_updated,
        COALESCE(
            (SELECT c1.rate_to_usd 
             FROM currency c1 
             WHERE c1.id = b.currency_id 
             AND c1.updated < b.updated
             ORDER BY c1.updated DESC 
             LIMIT 1),
            (SELECT c2.rate_to_usd 
             FROM currency c2 
             WHERE c2.id = b.currency_id 
             AND c2.updated > b.updated
             ORDER BY c2.updated ASC 
             LIMIT 1)
        ) AS rate_to_usd
    FROM balance b
 	JOIN (SELECT c.id, c.name FROM currency c GROUP BY c.id, c.name) AS c
            ON c.id = b.currency_id
)
SELECT 
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    nr.currency_name,
    nr.money * nr.rate_to_usd AS currency_in_usd
FROM nearest_rate nr
LEFT JOIN "user" u ON nr.user_id = u.id
ORDER BY name DESC, lastname ASC, currency_name ASC;

