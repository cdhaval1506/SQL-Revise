USE startersql;

-- CREATE TABLE users (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(100) NOT NULL,
--     email VARCHAR(100) UNIQUE NOT NULL,
--     gender ENUM('Male', 'Female', 'Other'),
--     date_of_birth DATE,
--     salary DECIMAL(10, 2),
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );
-- SELECT COUNT(*) FROM users WHERE gender = 'Male';
-- SELECT MIN(SALARY) as min_salary, MAX(SALARY) as max_salary FROM users;
-- SELECT * FROM users;
-- SELECT gender, AVG(SALARY) AS avg_salary FROM users GROUP By gender;	-- Shows the avg salaries of males and females seperately.
-- SELECT id, gender, name, length(name) AS name_len FROM users;          -- Gives the length of characters of names of the employees.
-- SELECT UPPER(name) AS upper_nam FROM users;
-- SELECT id, gender, LOWER(name) AS lower, CONCAT(LOWER(name), "1035") as username, YEAR(date_of_birth) AS time FROM users;

-- SELECT name, DATEDIFF(CURDATE(), date_of_birth) AS days FROM users;
-- SELECT salary,
-- ROUND(salary) AS rounded,
-- FLOOR(salary) AS floored,
-- CEIL(salary) AS ceiled
-- FROM users;

-- SELECT name,
-- gender,
-- IF(gender = 'Female', 'Yes', 'No')
-- AS is_female
-- FROM users;
-- SET autocommit = 0;
-- SELECT * FROM users;
-- COMMIT;
-- ROLLBACK;
-- DELETE from users WHERE id = 6;

-- SELECT * FROM users;
-- SET autocommit = 0;

-- DELETE FROM users WHERE id = 3;
-- rollback  
-- SELECT * FROM users;
-- SELECT * FROM addresses;

-- SELECT users.name, users.gender, addresses.city, addresses.state, addresses.id AS addresses_id -- INNER JOIN, LEFT JOIN AND RIGHT JOIN
-- FROM users 
-- RIGHT JOIN addresses ON users.id = addresses.user_id;

-- CREATE VIEW rich_users AS
-- SELECT * FROM users WHERE salary > 70000usersusersrich_users
-- UPDATE users SET salary = 45000 WHERE id = 2;	-- We update the salary of the Ananya in the original table.
-- SELECT * FROM rich_users;	-- And the rich_users table got updated accordingly our updates to the original table.

-- DROP VIEW rich_users;
-- We can drop the view from the database by DROP keyword.
-- CREATE INDEX idx_gender ON users(gender);
-- SHOW indexes FROM users;
-- SELECT * FROM users;

-- EXPLAIN SELECT * FROM users
-- WHERE gender = "Male" 

-- Now we will create multi column indexes
-- CREATE INDEX idx_gender_salary ON users (gender, salary);

-- SELECT * FROM users WHERE email = "aarav@example.com" AND gender = "Male"; This ran the query with the indexed search. 


-- SELECT AVG(salary) FROM users
-- SELECT * FROM users WHERE salary <  (SELECT AVG(salary) FROM users);

-- Complex subqueries

-- SELECT id, name , referred_by_id
-- FROM users
-- WHERE refered_by_id IN (
-- SELECT id FROM users WHERE salary < (SELECT AVG (salary) FROM users)
-- );

-- SELECT gender AS "Gender", AVG(salary) AS "Average Salary", COUNT(*) AS "Count"
-- FROM users
-- Group BY gender WITH ROLLUP
-- HAVING AVG(salary) < 69000;

-- SELECT referred_by_id, COUNT(*) AS total_referred
-- From users 
-- WHERE referred_by_id IS NOT NULL
-- GROUP BY referred_by_id 
-- HAVING COUNT(*) > 1;
-- DELIMITER $$

-- CREATE TRIGGER after_user_insert
-- AFTER INSERT ON users 
-- FOR EACH ROW 	-- Loop
-- BEGIN
-- 	INSERT INTO user_log (user_id, name)
--     VALUES (NEW.id, NEW.name);
-- END $$

-- DELIMITER ; 

-- INSERT INTO users (name, email, gender, date_of_birth, salary)
-- VALUES ("Dhaval", "dhavalc@gmail.com", "Male", "2003-06-15", "56000")

SELECT * FROM user_log;