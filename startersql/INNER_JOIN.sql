USE startersql;
-- ENUM stands for Enumeration. It is a data type in MySQL that allows a column to store one value from a predefined list of permitted values.

-- CREATE TABLE admin_users (
-- 	id INT PRIMARY KEY,
--     name VARCHAR(100),
--     email VARCHAR(100),
--     gender ENUM('MALE', 'FEMALE', 'OTHER'),
--     date_of_birth DATE,
--     salary INT
-- );

-- INSERT INTO admin_users (id, name, email, gender, date_of_birth, salary) VALUES
-- (101, 'Anil Kumar', 'anil@example.com', 'Male', '1985-04-12', 60000),
-- (102, 'Pooja Sharma', 'pooja@example.com', 'Female', '1992-09-20', 58000),
-- (103, 'Rakesh Yadav', 'rakesh@example.com', 'Male', '1989-11-05', 54000),
-- (104, 'Fatima Begum', 'fatima@example.com', 'Female', '1990-06-30', 62000);
-- SELECT * FROM users;
-- SELECT * FROM admin_users;
-- SELECT email, name, 'User' as role FROM  users
-- UNION
-- SELECT email, name, 'Admin' as role FROM admin_users;

-- ALTER TABLE users 
-- ADD COLUMN referred_by_id INT;
-- SELECT * FROM users;

-- UPDATE users SET referred_by_id = 1 WHERE id IN (2, 3, 5, 7, 15, 14, 16, 13);
-- UPDATE users SET referred_by_id = 2 WHERE id IN (4, 6, 8, 9)
-- SELECT * FROM users;

-- SELECT 
-- a.id,
-- a.name AS user_name,
-- b.name AS referred_by_name
-- FROM users a 
-- INNER JOIN users b ON a.referred_by_id = b.id;

SELECT * FROM users;