SELECT pizza_name, price, pizzeria.name AS pizzeria_name FROM menu
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
EXCEPT
SELECT pizza_name, price, pizzeria.name AS pizzeria_name FROM person_order
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
ORDER BY 1, 2