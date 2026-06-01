CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts (person_id, pizzeria_id, discount);

SET enable_seqscan = OFF;

EXPLAIN ANALYZE

SELECT pd.person_id, pd.pizzeria_id, discount, pz.name as pizzeria_name
FROM person_discounts pd
  JOIN pizzeria pz ON pz.id = pd.pizzeria_id; 