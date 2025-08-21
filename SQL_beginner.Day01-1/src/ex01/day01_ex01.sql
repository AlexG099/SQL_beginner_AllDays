SELECT object_name
FROM (
    SELECT name AS object_name, 1 AS sort FROM person
    UNION ALL
    SELECT pizza_name AS object_name, 2 AS sort FROM menu)
ORDER BY sort, object_name