CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer default 10)                               
RETURNS TABLE(fib_numb bigint) LANGUAGE SQL AS
$$
WITH RECURSIVE fib(fib_numb, next_num) AS
(SELECT 0 AS fib_numb, 1 AS next_num
UNION ALL
SELECT next_num, fib_numb + next_num
FROM fib WHERE next_num < pstop)
SELECT fib_numb FROM fib;
$$;

SELECT * FROM fnc_fibonacci(100);
SELECT * FROM fnc_fibonacci();