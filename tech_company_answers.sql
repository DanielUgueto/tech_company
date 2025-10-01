Single Table Assignments
1. 7654
SELECT employee_number
FROM employees
WHERE employee_name = 'MARTIN';

2. 7
SELECT employee_name, salary
FROM employees
WHERE salary > 1500;

3. AllEN, TURNER
SELECT employee_name
FROM employees
WHERE job_title = 'SALESMAN'
  AND salary > 1300;

4. SMITH, JONES, BLAKE, CLARK, SCOTT, KING, ADAMS, JAMES, FORD, MILLER
SELECT employee_name
FROM employees
WHERE job_title != 'SALESMAN';

5. SMITH,720.000, ADAMS,990.000, JAMES,855.000, MILLER,1170.000
SELECT employee_name, salary * 0.9 AS salary10
FROM employees
WHERE job_title = 'CLERK';

6. SMITH,1980-12-17, ALLEN,1981-02-20, WARD,1981-02-22, JONES,1981-04-02
SELECT employee_name, hire_date
FROM employees
WHERE hire_date < '1981-05-01';

7. KING,5000.00, SCOTT,3000.00, FORD,3000.00, JONES,2975.00, BLAKE,2850.00, CLARK,2450.00, ALLEN,1600.00, TURNER,1500.00, MILLER,1300.00, WARD,1250.00, MARTIN,1250.00, ADAMS,1100.00, JAMES,950.00, SMITH,800.00
SELECT employee_name, salary
FROM employees
ORDER BY salary DESC;

8. ACCOUNTING,NEW YORK, RESEARCH,DALLAS, SALES,CHICAGO, OPERATIONS,BOSTON
SELECT department_name, office_location
FROM departments;

9. ACCOUNTING
SELECT department_name
FROM departments
WHERE office_location = 'NEW YORK';

10. JONES or JAMES
SELECT employee_name
FROM employees
WHERE employee_name LIKE 'J%S';

11. JONES,MANAGER
SELECT employee_name, job_title
FROM employees
WHERE employee_name LIKE 'J%S'
  AND job_title ='MANAGER';

12. (KING,1, 10,2, 20,5, 30,6
SELECT department_number, COUNT(*) AS employee_count
FROM employees
GROUP BY department_number;



Aggregate functions
1. 1100.00,3000.00,2518.750000,10075.00,20     1250.00,2850.00,1690.000000,8450.00,30     1300.00,2450.00,1875.000000,3750.00,10
SELECT MIN(salary) AS min_salary, MAX(salary) AS max_salary, AVG(salary) AS avg_salary, SUM(salary) AS sum_salary, department_number
FROM employees
WHERE salary BETWEEN 1000 AND 4500
GROUP BY department_number
ORDER BY sum_salary DESC;

2. 14
SELECT COUNT(*) AS total_employees
FROM employees;

3. 29025.00
SELECT SUM(salary) AS total_salary
FROM employees;

4. 2175.000000
SELECT AVG(salary) AS avg_salary
FROM employees
WHERE department_number = 20;

5. CLERK, SALESMAN, MANAGER, ANALYST, PRESIDENT
SELECT DISTINCT job_title
FROM employees;

6. (KING),1, 10,2, 20,5, 30,6
SELECT department_number, COUNT(*) AS employee_count
FROM employees
GROUP BY department_number;

7. 5000.00,(KING), 3000.00,20, 2850.00,30, 2450.00,10
SELECT MAX(salary) AS max_salary, department_number
FROM employees
GROUP BY department_number
ORDER BY max_salary DESC;

8. 31225.00
SELECT SUM(salary + IFNULL(commission, 0)) AS total_salary
FROM employees;



JOIN Assignments
1.
7782,CLARK,MANAGER,7839,1981-06-09,2450.00,,10,ACCOUNTING
7934,MILLER,CLERK,7782,1982-01-23,1300.00,,10,ACCOUNTING
7369,SMITH,CLERK,7902,1980-12-17,800.00,,20,RESEARCH
7566,JONES,MANAGER,7839,1981-04-02,2975.00,,20,RESEARCH
7788,SCOTT,ANALYST,7566,1987-04-19,3000.00,,20,RESEARCH
7876,ADAMS,CLERK,7788,1987-05-23,1100.00,,20,RESEARCH
7902,FORD,ANALYST,7566,1981-12-03,3000.00,,20,RESEARCH
7499,ALLEN,SALESMAN,7698,1981-02-20,1600.00,300.00,30,SALES
7521,WARD,SALESMAN,7698,1981-02-22,1250.00,500.00,30,SALES
7654,MARTIN,SALESMAN,7698,1981-09-28,1250.00,1400.00,30,SALES
7698,BLAKE,MANAGER,7839,1981-05-01,2850.00,,30,SALES
7844,TURNER,SALESMAN,7698,1981-09-08,1500.00,0.00,30,SALES
7900,JAMES,CLERK,7698,1981-12-03,950.00,,30,SALES
SELECT e.*, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_number = d.department_number;

2.
ADAMS,RESEARCH
ALLEN,SALES
BLAKE,SALES
CLARK,ACCOUNTING
FORD,RESEARCH
JAMES,SALES
JONES,RESEARCH
MARTIN,SALES
MILLER,ACCOUNTING
SCOTT,RESEARCH
SMITH,RESEARCH
TURNER,SALES
WARD,SALES
SELECT e.*, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_number = d.department_number
    ORDER BY e.employee_name ASC;

3. Because KING is not part of any department, so when we use LEFT JOIN it shows all employees even if they do not have a department. It just shows up as NULL.
SELECT e.*, d.department_name
FROM employees e
LEFT JOIN departments d
    ON e.department_number = d.department_number
    ORDER BY e.employee_name ASC;

4 & 5. Department 40 (Operations) has no employees.
SELECT departments.department_name, COUNT(employees.employee_number)
FROM employees
            RIGHT JOIN departments
         -- JOIN departments
              ON departments.department_number = employees.department_number
GROUP BY department_name;

6.
SELECT * -- here we are selecting everything from the tables we will declare underneath
FROM employees employee -- now we are selecting the table employees and giving it the alias employee
         JOIN employees manager -- we are calling an instance of employee with the alias manager
              ON employee.manager_id = manager.employee_number -- manager id gets joint with the corresponding employee number
ORDER BY employee.employee_name; -- sorting by name

7.
7839,
7839,
7839,
7902,7566
7788,7566
7698,7839
7698,7839
7698,7839
7566,7839
7698,7839
7698,7839
7566,7839
7782,7839
SELECT manager.employee_number, manager.manager_id
FROM employees employee
         JOIN employees manager
              ON employee.manager_id = manager.employee_number
ORDER BY manager_id ASC;

8. 20 5, 30 6
SELECT employees.department_number, COUNT(employees.department_number) as number_of_employees
FROM employees
GROUP BY department_number
HAVING COUNT(*) > (3);

9. 2975.00,JONES, 2850.00,BLAKE, 2450.00,CLARK, 3000.00,SCOTT, 5000.00,KING, 3000.00,FORD
SELECT salary, employee_name
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);



Join Table (Many-to-many)
1.
CREATE TABLE leaders(
    leader_number INTEGER UNIQUE NOT NULL,
    leader_name VARCHAR(100) NOT NULL,
    leader_salary DECIMAL(10,2),
    leader_commission DECIMAL(10,2),
    department_number INTEGER,
    PRIMARY KEY (leader_number),
    FOREIGN KEY (department_number) REFERENCES departments(department_number)
);

INSERT INTO leaders (leader_number, leader_name, leader_salary, leader_commission, department_number) VALUES (1, 'DANIEL', 8200, 200, 40);
INSERT INTO leaders (leader_number, leader_name, leader_salary, leader_commission, department_number) VALUES (2, 'PETER', 6000, 500, 40);

2.
CREATE TABLE employees_leaders (
    employee_number INTEGER,
    leader_number INTEGER,
    PRIMARY KEY (employee_number,leader_number),
    FOREIGN KEY (employee_number) REFERENCES employees(employee_number),
    FOREIGN KEY (leader_number) REFERENCES leaders(leader_number)
);

3.
INSERT INTO employees_leaders(employee_number, leader_number) VALUES (7839, 1);
INSERT INTO employees_leaders(employee_number, leader_number) VALUES (7566, 1);
INSERT INTO employees_leaders(employee_number, leader_number) VALUES (7782, 2);
INSERT INTO employees_leaders(employee_number, leader_number) VALUES (7698, 2);

4. JONES,DANIEL, KING,DANIEL, BLAKE,PETER, CLARK,PETER
SELECT e.employee_name, l.leader_name -- alias e og l
FROM employees e
INNER JOIN employees_leaders el
ON e.employee_number = el.employee_number -- vi linker employees til employe_leaders baseret på employee_number
         INNER JOIN leaders l
    ON l.leader_number = el.leader_number; -- samme her, vi linker employe_leaders til leaders baseret på leader_number