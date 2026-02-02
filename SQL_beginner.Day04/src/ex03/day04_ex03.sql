SELECT gen.generated_date AS missing_date
FROM v_generated_dates gen
LEFT JOIN person_visits pv ON gen.generated_date = pv.visit_date
WHERE pv.visit_date is null
ORDER BY 1