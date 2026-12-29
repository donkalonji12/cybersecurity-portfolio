-- 1. Retrieve after-hours failed login attempts

SELECT *
FROM log_in_attempts
WHERE login_time > '18:00:00'
AND success = 0;


-- 2. Retrieve login attempts on specific dates

SELECT *
FROM log_in_attempts
WHERE login_date = '2022-05-09'
OR login_date = '2022-05-08';


-- 3. Retrieve login attempts outside Mexico

SELECT *
FROM log_in_attempts
WHERE NOT country LIKE 'MEX%';


-- 4. Retrieve Marketing employees in the East building

SELECT *
FROM employees
WHERE department = 'Marketing'
AND office LIKE 'EAST%';


-- 5. Retrieve employees in Finance or Sales

SELECT *
FROM employees
WHERE department = 'Finance'
OR department = 'Sales';


-- 6. Retrieve employees outside Information Technology

SELECT *
FROM employees
WHERE NOT department = 'Information Technology';
