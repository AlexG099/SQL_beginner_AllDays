(SELECT pizzeria.name as pizzeria_name
FROM person 
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE person.gender = 'female'
EXCEPT
SELECT pizzeria.name as pizzeria_name
FROM person 
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE person.gender = 'male' )
UNION 
(SELECT pizzeria.name as pizzeria_name
FROM person 
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE person.gender = 'male' 
EXCEPT 
SELECT pizzeria.name as pizzeria_name
FROM person 
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE person.gender = 'female')
ORDER BY 1