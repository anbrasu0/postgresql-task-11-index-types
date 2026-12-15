CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary NUMERIC(10,2),
    is_active BOOLEAN,
    details JSONB
);

INSERT INTO employees (name, department, salary, is_active, details)
VALUES
('Arun', 'IT', 45000, TRUE, '{"skills":["Python","SQL"]}'),
('Bala', 'HR', 35000, TRUE, '{"skills":["Recruitment"]}'),
('Kumar', 'IT', 55000, FALSE, '{"skills":["Java","SQL"]}'),
('Ravi', 'Finance', 40000, TRUE, '{"skills":["Excel"]}'),
('Priya', 'IT', 60000, TRUE, '{"skills":["Python","Java"]}'),
('Divya', 'HR', 38000, FALSE, '{"skills":["Communication"]}');

INSERT INTO employees (name, department, salary, is_active, details)
SELECT
    'Employee_' || n,
    CASE
        WHEN n % 3 = 0 THEN 'IT'
        WHEN n % 3 = 1 THEN 'HR'
        ELSE 'Finance'
    END,
    25000 + (n * 100),
    n % 2 = 0,
    jsonb_build_object('skills', ARRAY['Python','SQL'])
FROM generate_series(1, 1000) AS n;

CREATE INDEX idx_salary
ON employees(salary);

CREATE INDEX idx_details_gin
ON employees USING GIN(details);

CREATE INDEX idx_active_department
ON employees(department)
WHERE is_active = TRUE;

ANALYZE employees;

SELECT * FROM employees
WHERE salary > 50000;

SELECT * FROM employees
WHERE details @> '{"skills":["Python"]}';

SELECT * FROM employees
WHERE department = 'IT'
AND is_active = TRUE;

EXPLAIN ANALYZE
SELECT * FROM employees
WHERE salary = 45000;

EXPLAIN ANALYZE
SELECT * FROM employees
WHERE details @> '{"skills":["Python"]}';

EXPLAIN ANALYZE
SELECT * FROM employees
WHERE department = 'IT'
AND is_active = TRUE;

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'employees';



