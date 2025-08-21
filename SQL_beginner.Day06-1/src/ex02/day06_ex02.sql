SELECT person.name, menu.pizza_name, menu.price, 
	(menu.price * (1 - person_discounts.discount * 0.01)) AS discount_price, 
	pizzeria.name AS pizzeria_name 
FROM person_order JOIN menu ON menu.id = person_order.menu_id
JOIN person ON person.id = person_order.person_id
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN person_discounts ON person_discounts.person_id = person.id 
	AND person_discounts.pizzeria_id = menu.pizzeria_id
ORDER BY person.name, pizza_name