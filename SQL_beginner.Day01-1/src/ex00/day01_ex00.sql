SELECT id AS object_id, name AS object_name from person
UNION
SELECT id AS object_id, pizza_name AS object_name from menu
ORDER BY object_id, object_name