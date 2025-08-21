-- Session #1
BEGIN;
SHOW TRANSACTION ISOLATION LEVEL;

SELECT * FROM pizzeria WHERE name = 'Pizza Hut';  

UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

COMMIT; --will show 4

SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; --after COMMIT in session #2 will show 3.6


-- Session #2
BEGIN;
SHOW TRANSACTION ISOLATION LEVEL;

SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut'; --until 'COMMIT' is typed in session #1, this command will not work

COMMIT;

SELECT * FROM pizzeria WHERE name = 'Pizza Hut';