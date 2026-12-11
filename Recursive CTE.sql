 -- Recursive CTE

/*

what is a Recursive CTE?
A Recursive CTE is a SQL query that calls itself repeatedly until a stopping condition is reached.

Think of it like a loop in Python.
- Normal CTE → Executes a query and returns results.
- Recursive CTE → Repeats a query using its previous result.

*/


-- Example query
WITH RECURSIVE numbers AS(
	SELECT 1 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 5
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 1
	FROM numbers
	WHERE num < 10
)
SELECT * FROM numbers;


-- another example query
WITH RECURSIVE numbers AS(
	SELECT 2 AS num

	UNION ALL

	SELECT num + 2
	FROM numbers
	WHERE num < 10 
)
SELECT * FROM numbers;

/*

A Recursive CTE is a SQL query that repeatedly executes a query using its previous result until the stopping condition becomes false


*/

ALTER TABLE employees ADD COLUMN manager_id INT;

SELECT * FROM employees;

-- Correcting employee id
UPDATE employees
SET employee_id = 4 
where name = 'Sky';


-- Assigning managers
UPDATE employees 
SET manager_id = 1
WHERE name = 'Gun';

UPDATE employees 
SET manager_id = 2
WHERE name = 'Cloud';

UPDATE employees 
SET manager_id = 3
WHERE name = 'Sky';


WITH RECURSIVE employee_hierarchy AS (

	SELECT employee_id,name,manager_id,
	1 AS level 
	FROM employees WHERE manager_id IS NULL

	UNION ALL

	SELECT e.employee_id,e.name,e.manager_id,eh.level + 1
	FROM employees e
	JOIN employee_hierarchy eh
	ON e.manager_id = eh.employee_id 
)
SELECT * FROM employee_hierarchy;