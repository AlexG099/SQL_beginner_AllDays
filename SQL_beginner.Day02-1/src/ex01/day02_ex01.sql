SELECT md::date as missing_date 
FROM 
	(SELECT * FROM person_visits WHERE person_id = 1 or person_id = 2) pv 
RIGHT JOIN generate_series('2022-01-01','2022-01-10', interval '1 day') as md 
ON pv.visit_date = md 
WHERE pv.id is NULL