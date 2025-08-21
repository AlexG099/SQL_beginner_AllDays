SELECT name FROM person
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON menu.id = person_order.menu_id
WHERE gender = 'male' and address IN ('Moscow', 'Samara') and
	pizza_name IN ('pepperoni pizza', 'mushroom pizza')
ORDER BY name DESC