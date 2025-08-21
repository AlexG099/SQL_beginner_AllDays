SELECT name, sum(total_count) AS total_count
FROM 
	(SELECT pizzeria.name, count(*) AS total_count
	FROM person_order JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	GROUP BY pizzeria.name
	UNION ALL
	SELECT pizzeria.name, count(*) AS total_count
	FROM person_visits JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	GROUP BY pizzeria.name)
GROUP BY name
ORDER BY total_count DESC, name