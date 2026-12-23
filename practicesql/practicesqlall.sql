-- CREATE DATABASE practicesql;

USE practicesql;

-- CREATE TABLE students (
-- Sr_No INT PRIMARY KEY AUTO_INCREMENT,
-- Name VARCHAR (100) NOT NULL,
-- Enrollment_id INT UNIQUE NOT NULL,
-- email VARCHAR(100) UNIQUE,
-- CGPA DECIMAL(4, 2) CHECK (CGPA BETWEEN 0 AND 10)
-- );

-- INSERT INTO students (Name, Enrollment_id, email, CGPA)		Query to insert the data.
-- VALUES
-- ('Aarav Patel', 2026001, 'aarav.patel@example.com', 8.75),
-- ('Priya Sharma', 2026002, 'priya.sharma@example.com', 9.12),
-- ('Rahul Verma', 2026003, 'rahul.verma@example.com', 6.45),
-- ('Ananya Singh', 2026004, 'ananya.singh@example.com', 9.56),
-- ('Rohan Shah', 2026005, 'rohan.shah@example.com', 7.38),
-- ('Sneha Gupta', 2026006, 'sneha.gupta@example.com', 8.21),
-- ('Aditya Mehta', 2026007, 'aditya.mehta@example.com', 5.67),
-- ('Isha Desai', 2026008, 'isha.desai@example.com', 8.75),
-- ('Vivek Joshi', 2026009, 'vivek.joshi@example.com', 6.92),
-- ('Neha Yadav', 2026010, 'neha.yadav@example.com', 9.34),
-- ('Arjun Kumar', 2026011, 'arjun.kumar@example.com', 7.81),
-- ('Kavya Reddy', 2026012, 'kavya.reddy@example.com', 8.45),
-- ('Dev Trivedi', 2026013, 'dev.trivedi@example.com', 4.85),
-- ('Riya Jain', 2026014, 'riya.jain@example.com', 9.78),
-- ('Karan Malhotra', 2026015, 'karan.malhotra@example.com', 6.25),
-- ('Meera Nair', 2026016, 'meera.nair@example.com', 8.92),
-- ('Yash Chauhan', 2026017, 'yash.chauhan@example.com', 7.38),
-- ('Diya Kapoor', 2026018, 'diya.kapoor@example.com', 9.05),
-- ('Harsh Pandya', 2026019, 'harsh.pandya@example.com', 5.42),
-- ('Simran Kaur', 2026020, 'simran.kaur@example.com', 8.64),
-- ('Dhruv Soni', 2026021, 'dhruv.soni@example.com', 7.15),
-- ('Aditi Mishra', 2026022, 'aditi.mishra@example.com', 9.89),
-- ('Manav Bhatt', 2026023, 'manav.bhatt@example.com', 6.78),
-- ('Pooja Thakur', 2026024, 'pooja.thakur@example.com', 8.21),
-- ('Sahil Khan', 2026025, 'sahil.khan@example.com', 7.56),
-- ('Nisha Rao', 2026026, 'nisha.rao@example.com', 10.00),
-- ('Parth Dave', 2026027, 'parth.dave@example.com', 4.32),
-- ('Tanvi Saxena', 2026028, 'tanvi.saxena@example.com', 8.45),
-- ('Mohit Agarwal', 2026029, 'mohit.agarwal@example.com', 6.45),
-- ('Shreya Kulkarni', 2026030, 'shreya.kulkarni@example.com', 9.23);

-- ALTER TABLE students
-- ADD COLUMN City VARCHAR(100);

-- UPDATE students
-- Set City = CASE Enrollment_id
--     WHEN 2026001 THEN 'Ahmedabad'
--     WHEN 2026002 THEN 'Delhi'
--     WHEN 2026003 THEN 'Mumbai'
--     WHEN 2026004 THEN 'Pune'
--     WHEN 2026005 THEN 'Ahmedabad'
--     WHEN 2026006 THEN 'Surat'
--     WHEN 2026007 THEN 'Mumbai'
--     WHEN 2026008 THEN 'Ahmedabad'
--     WHEN 2026009 THEN 'Vadodara'
--     WHEN 2026010 THEN 'Delhi'
--     WHEN 2026011 THEN 'Bengaluru'
--     WHEN 2026012 THEN 'Hyderabad'
--     WHEN 2026013 THEN 'Surat'
--     WHEN 2026014 THEN 'Mumbai'
--     WHEN 2026015 THEN 'Delhi'
--     WHEN 2026016 THEN 'Bengaluru'
--     WHEN 2026017 THEN 'Ahmedabad'
--     WHEN 2026018 THEN 'Pune'
--     WHEN 2026019 THEN 'Vadodara'
--     WHEN 2026020 THEN 'Delhi'
--     WHEN 2026021 THEN 'Surat'
--     WHEN 2026022 THEN 'Mumbai'
--     WHEN 2026023 THEN 'Ahmedabad'
--     WHEN 2026024 THEN 'Pune'
--     WHEN 2026025 THEN 'Hyderabad'
--     WHEN 2026026 THEN 'Bengaluru'
--     WHEN 2026027 THEN 'Vadodara'
--     WHEN 2026028 THEN 'Delhi'
--     WHEN 2026029 THEN 'Mumbai'
--     WHEN 2026030 THEN 'Pune'
--     ELSE City
-- END
-- WHERE Enrollment_id BETWEEN 2026001 AND 2026030;		We write where because it Restricts the update operation to students whose enrollment IDs fall within the specified range, including both endpoints.

-- SELECT * FROM students WHERE name LIKE "a%";    -- This is a Wildcard operator which gives us only the entries  in which the name starts with A.
-- SELECT * FROM students WHERE name LIKE "_a_%";    -- This is a Wildcard operator which gives us only the entries  in which the name starts with A and _ STANDS FOR NON MAYCHING VALUES.

-- SELECT * FROM students
-- ORDER BY Sr_No
-- LIMIT 5 OFFSET 10;	-- Gives only 5 records, skipping the prior 10 (OFFSET) (Used for pagination)

-- ALTER TABLE students 	-- Added gender column to practice the concepts of DISTINCT, 
-- ADD COLUMN Gender INT;

-- ALTER TABLE students
-- MODIFY COLUMN Gender ENUM("Boy", "Girl", "Other");		-- 

-- UPDATE students
-- SET Gender = CASE
--     WHEN Enrollment_id IN (
--         2026001, 2026003, 2026005, 2026007,
--         2026009, 2026011, 2026013, 2026015,
--         2026017, 2026019, 2026021, 2026023,
--         2026025, 2026027, 2026029
--     ) THEN 'Boy'

--     WHEN Enrollment_id IN (
--         2026002, 2026004, 2026006, 2026008,
--         2026010, 2026012, 2026014, 2026016,
--         2026018, 2026020, 2026022, 2026024,
--         2026026, 2026028, 2026030
--     ) THEN 'Girl'

--     ELSE Gender
-- END
-- WHERE Enrollment_id BETWEEN 2026001 AND 2026030;		-- Insert the data into Gender column through CASE.

-- SELECT DISTINCT gender FROM students-- This shows the distinct values of particular column.alter

-- ALTER TABLE students
-- MODIFY COLUMN City VARCHAR(150);	-- Alter only the data type of the column

-- ALTER TABLE students
-- CHANGE COLUMN Enrollment_id E_id INT UNIQUE NOT NULL; 	CHANGE is used to alter data type as well as the name of the column name.alter
-- SELECT * FROM students WHERE Sr_No = 30;
-- SELECT name, city, CGPA 
-- From students 
-- WHERE CGPA > 7.5 
-- AND City IN ('Ahmedabad', 'Mumbai')
-- ORDER BY CGPA DESC;

-- SELECT * FROM students;

-- SELECT city, AVG(CGPA) as avg_cgpa, COUNT(*) AS total_students
-- FROM students
-- GROUP BY city
-- ORDER BY avg_cgpa DESC;

-- SELECT city,
-- 	COUNT(*) AS total_students,
--     ROUND(AVG(CGPA), 2) AS avg_cgpa
-- FROM students
-- GROUP BY city 
-- HAVING COUNT(*) >= 3 AND AVG(CGPA) > 8.0 
-- ORDER BY AVG(CGPA) DESC;

-- SELECT city,
-- 	COUNT(*) AS total_students,
-- 	ROUND(AVG(CGPA), 2) AS avg_cgpa
-- FROM students
-- WHERE CGPA > 7.0
-- GROUP BY city
-- HAVING COUNT(*) >= 2
-- ORDER BY total_students DESC;

-- SELECT city, 
-- 	COUNT(*) AS total_girls,
-- -- 	AVG(CGPA) AS avg_cgpa, 
-- 	ROUND(AVG(CGPA), 2)
-- FROM students
-- WHERE gender = "Girl" 
-- GROUP BY city 
-- HAVING COUNT(*) >= 2 AND AVG(CGPA) >= 2 
-- ORDER BY AVG(CGPA) DESC;

-- SELECT city,
-- 	gender,
--     COUNT(*) AS total_students,
--     ROUND(AVG(CGPA), 2) AS avg_cgpa
-- FROM students
-- WHERE CGPA > 6.0
-- GROUP BY city, gender
-- HAVING COUNT(*) >= 2
-- ORDER BY AVG(CGPA) DESC;

-- SELECT city,
-- 	COUNT(*) AS total_students,
--     ROUND(AVG(CGPA), 2) AS avg_cgpa,
--     MAX(CGPA) as highest_cgpa
-- FROM students 
-- WHERE CGPA >= 7
-- GROUP BY city
-- HAVING COUNT(*) >= 2
-- ORDER BY AVG(CGPA) DESC
-- LIMIT 3;

-- SELECT name, city, gender, CGPA
-- FROM students
-- ORDER BY CGPA ASC
-- LIMIT 1 OFFSET 1; 

-- Question 1/10 — Easy
-- Using the students table:
-- - Display Name, City and CGPA.
-- - Include only students with a CGPA greater than 7.5.
-- - Sort the results from highest to lowest CGPA.

-- SELECT name, city, CGPA
-- FROM students
-- WHERE CGPA > 7.5
-- ORDER BY CGPA DESC;

-- Question 2/10 — Easy 🟢
-- Using the students table:
-- - Display Name, City, Gender and CGPA.
-- - Include only girls who live in Mumbai or Pune.
-- - Include only students with a CGPA greater than or equal to 8.
-- - Sort the results from lowest to highest CGPA.

-- SELECT name, city, gender, CGPA
-- FROM students
-- WHERE gender = "girl" 
-- AND city IN ('Mumbai', 'Pune')
-- AND CGPA >= 8
-- ORDER BY CGPA ASC;

-- Using the students table:
-- - Display Name, City and CGPA.
-- - Exclude students from Mumbai and Delhi.
-- - Include only students whose CGPA is between 7 and 9 (inclusive).
-- - Display only the top 5 students based on CGPA, highest first.

-- SELECT name, city, CGPA
-- FROM students 
-- WHERE city  NOT IN ('Mumbai', 'Delhi')
-- AND CGPA BETWEEN 7 AND 9
-- ORDER BY CGPA DESC
-- LIMIT 5;

-- Using the students table, write a single query to:
-- - Find the total number of girls from Mumbai and Pune combined.
-- - Calculate their average CGPA.
-- - Consider only girls whose CGPA is greater than or equal to 8.
-- - Name the output columns Total_Students and Average_CGPA.

-- SELECT
-- 	COUNT(*) AS total_student,
--     AVG(CGPA) AS avg_cgpa
-- FROM students 
-- WHERE CGPA >= 8 
-- 	AND gender = 'girl' 
-- 	AND city IN ('Mumbai', 	'Pune')

-- Using your students table, write a single SQL query to:
-- - Display each city.
-- - Calculate the total number of students in each city.
-- - Calculate the average CGPA of each city.
-- - Include only cities having at least 3 students.
-- - Sort the results by average CGPA, highest first.

-- SELECT city,
-- 	COUNT(*) AS total_students,
--     AVG(CGPA) AS avg_cgpa
-- FROM students
-- GROUP BY city
-- HAVING COUNT(*) >= 3
-- ORDER BY AVG(CGPA) DESC;

-- Question 6/10 — Moderate 🟡
-- Using the students table, write a single SQL query to:
-- - Consider only girls whose CGPA is greater than or equal to 7.
-- - Calculate the total number of qualifying girls in each city.
-- - Calculate their average CGPA for each city.
-- - Include only cities having at least 2 qualifying girls.
-- - Sort the results by average CGPA, highest first.

-- SELECT city,
-- 	COUNT(*) AS total_girls,
--     AVG(CGPA) AS avg_cgpa
-- FROM students
-- WHERE gender = 'girl' 
-- 	AND CGPA >= 7
-- GROUP BY city
-- HAVING COUNT(*) >= 2
-- ORDER BY avg_cgpa DESC;

-- Using your students table, write a single SQL query to:
-- - Exclude students from Delhi and Mumbai.
-- - Group the remaining students by gender.
-- - Calculate the total number of students for each gender.
-- - Calculate their average, highest and lowest CGPA.
-- - Include only groups whose average CGPA is greater than 7.5.
-- - Sort the results by average CGPA in descending order.

-- SELECT gender,
-- 	COUNT(*) AS total_students,
--     AVG(CGPA) AS avg_cgpa,
--     MAX(CGPA) AS highest_cgpa,
--     MIN(CGPA) AS lowest_cgpa
-- FROM students
-- WHERE city NOT IN ('Delhi', 'Mumbai')
-- GROUP BY gender
-- -- HAVING AVG(CGPA) >= 7.5 
-- ORDER BY avg_cgpa DESC;

-- Using the students table, write a single SQL query to:
-- - Exclude students whose CGPA is below 6.
-- - Calculate the total number of boys and girls separately within each city.
-- - Calculate the average and highest CGPA for each of these groups.
-- - Include only groups having at least 2 students and an average CGPA greater than 7.
-- - Sort by city alphabetically and then by average CGPA in descending order within each city.

-- SELECT city, gender,
-- 	COUNT(*) AS total_students,
-- 	AVG(CGPA) AS avg_cgpa,
-- 	MAX(CGPA) AS highest_cgpa
-- FROM students
-- WHERE CGPA >= 6
-- GROUP BY city, gender
-- HAVING COUNT(*) >= 2 AND avg_cgpa > 7
-- ORDER BY city ASC, avg_cgpa DESC;

-- Imagine you're working as a Data Analyst for a university. Management wants to identify the top 3 academically performing cities.

-- Write a single SQL query to:
-- - Exclude students from Delhi.
-- - Consider only students whose CGPA is between 6.5 and 10, inclusive.
-- - Calculate the total number of qualifying students in each city.
-- - Calculate the average, highest and lowest CGPA of each city.
-- - Calculate the difference between the highest and lowest CGPA and name it CGPA_Gap.
-- - Include only cities having at least 3 qualifying students and an average CGPA of at least 7.5.
-- - Display only the top 3 cities based on average CGPA.
-- - If two cities have the same average CGPA, prioritise the city with more qualifying students.

-- SELECT city,
-- 	COUNT(*) AS total_students,
--     AVG(CGPA) AS avg_cgpa,
--     MAX(CGPA) AS highest_cgpa,
--     MIN(CGPA) AS lowest_cgpa,
--     MAX(CGPA) - MIN(CGPA) AS CGPA_Gap
-- FROM students
-- WHERE CGPA BETWEEN 6.5 AND 10  AND city NOT IN ('Delhi')
-- GROUP BY city
-- HAVING total_students >= 3 AND avg_cgpa >= 7.5
-- ORDER BY avg_cgpa DESC, total_students DESC 
-- LIMIT 3;

-- Question 10/10 — Final Boss 🔴
-- Imagine a university wants to identify its most academically consistent student groups.

-- Write a single SQL query that satisfies the following requirements.
-- - Exclude students from Mumbai and Delhi.
-- - Consider only students whose CGPA is between 6 and 10, inclusive.
-- - Analyse boys and girls separately within each city.
-- - Calculate the total number of qualifying students in each group.
-- - Calculate the average, highest and lowest CGPA.
-- - Calculate the difference between the highest and lowest CGPA as CGPA_Gap.
-- - Include only groups satisfying all three conditions below.
--   - At least 2 qualifying students.
--   - Average CGPA of at least 7.5.
--   - CGPA gap of at most 3.
-- - Prioritise groups having the smallest CGPA gap.
-- - If two groups have the same gap, prioritise the higher average CGPA.
-- - If both are equal, prioritise the group with more students.
-- - Display only the top 3 groups.

-- SELECT city, gender,
--  	COUNT(*) AS total_students,
-- 	AVG(CGPA) AS avg_cgpa,
-- 	MAX(CGPA) AS highest_cgpa,
-- 	MIN(CGPA) AS lowest_cgpa,
-- 	MAX(CGPA) - MIN(CGPA) AS CGPA_Gap
-- FROM students
-- WHERE city NOT IN ('Mumbai', 'Delhi') AND CGPA BETWEEN 6 AND 10
-- GROUP BY city, gender
-- HAVING total_students >= 2 AND avg_cgpa >= 7.5 AND CGPA_Gap <= 3
-- ORDER BY CGPA_Gap ASC, avg_cgpa DESC, total_students DESC
-- LIMIT 3;