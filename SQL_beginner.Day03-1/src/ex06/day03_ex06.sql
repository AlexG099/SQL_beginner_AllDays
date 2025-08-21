SELECT menu_1.pizza_name, pizzeria_1.name as pizzeria_name_1, 
	pizzeria_2.name as pizzeria_name_2, menu_1.price 
FROM pizzeria pizzeria_1
JOIN menu menu_1 ON menu_1.pizzeria_id = pizzeria_1.id
JOIN pizzeria AS pizzeria_2 ON pizzeria_1.id > pizzeria_2.id
JOIN menu menu_2 ON menu_2.pizzeria_id = pizzeria_2.id
WHERE menu_1.pizza_name = menu_2.pizza_name AND menu_1.price = menu_2.price
ORDER BY 1