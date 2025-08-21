CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[]) --variadic means undefined number of args                           
RETURNS numeric LANGUAGE SQL AS
$$
SELECT min(i) FROM unnest(arr) AS res(i);
$$;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);