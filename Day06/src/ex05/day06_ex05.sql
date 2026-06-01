COMMENT ON TABLE person_discounts IS 'Задача таблицы хранить в себе персональные скидки';
COMMENT ON COLUMN person_discounts.id IS 'По столбцу id задается первичный ключ';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Внешний для пиццерий';
COMMENT ON COLUMN person_discounts.person_id IS 'Внешний для персон';
COMMENT ON COLUMN person_discounts.discount IS 'Расчитываемая персональная скидка';