CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    salary INT CHECK (salary > 0)
);

INSERT INTO employees (emp_name, salary) VALUES
('Rahul', 35000),
('Sneha', 55000),
('Amit', 80000),
('Priya', 45000);

---Example 1: Calculate Bonus Based on Salary

CREATE OR REPLACE FUNCTION calculate_bonus(salary INT)
RETURNS INT AS $$
BEGIN
    IF salary > 70000 THEN
        RETURN salary * 0.15;        -- 15% bonus
    ELSIF salary > 50000 THEN
        RETURN salary * 0.10;        -- 10%
    ELSE
        RETURN salary * 0.05;        -- 5%
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT calculate_bonus(80000);
SELECT calculate_bonus(55000);
SELECT calculate_bonus(40000);

SELECT emp_id, emp_name, salary, calculate_bonus(salary) AS bonus
FROM employees;

CREATE TABLE persons (
    person_id SERIAL PRIMARY KEY,
    person_name VARCHAR(100),
    age INT CHECK(age >= 1 AND age <= 120)
);

INSERT INTO persons (person_name, age) VALUES
('Karan', 15),
('Riya', 28),
('Manoj', 45),
('Anita', 70);

----Example 2: Check Age Category

CREATE OR REPLACE FUNCTION check_age_group(age INT)
RETURNS TEXT AS $$
BEGIN
    IF age < 18 THEN
        RETURN 'Minor';
    ELSIF age BETWEEN 18 AND 40 THEN
        RETURN 'Adult';
    ELSIF age BETWEEN 41 AND 60 THEN
        RETURN 'Middle-aged';
    ELSE
        RETURN 'Senior Citizen';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT check_age_group(15);
SELECT check_age_group(30);
SELECT check_age_group(50);
SELECT check_age_group(70);

SELECT person_id, person_name, age, check_age_group(age) AS age_group
FROM persons;



