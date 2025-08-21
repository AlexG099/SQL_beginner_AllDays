SELECT name FROM person
JOIN person_order po ON person.id = po.person_id
JOIN menu ON menu.id = po.menu_id
WHERE pizza_name = 'pepperoni pizza' AND gender = 'female'
INTERSECT 
SELECT name FROM person
JOIN person_order po ON person.id = po.person_id
JOIN menu ON menu.id = po.menu_id
WHERE pizza_name = 'cheese pizza' AND gender = 'female'
ORDER BY name