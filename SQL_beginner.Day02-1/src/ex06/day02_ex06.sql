SELECT pizza_name, pizzeria.name FROM menu
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN person_order ON menu.id = person_order.menu_id
JOIN person ON person.id = person_order.person_id
WHERE person.name IN ('Anna', 'Denis')
ORDER BY 1, 2