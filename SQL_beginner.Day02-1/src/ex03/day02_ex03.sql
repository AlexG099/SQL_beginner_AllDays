WITH gen_dates AS 
	(SELECT * FROM person_visits WHERE person_id = 1 or person_id = 2),
	md as (SELECT md::date
    FROM generate_series('2022-01-01','2022-01-10', interval '1 day') as md)	
SELECT md::date as missing_date FROM gen_dates 
RIGHT JOIN md ON gen_dates.visit_date = md 
WHERE gen_dates is NULL