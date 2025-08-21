SET enable_seqscan = OFF;
EXPLAIN ANALYSE 
SELECT pizza_name, pizzeria.name AS pizzeria_name
FROM menu m JOIN pizzeria ON pizzeria.id = m.pizzeria_id