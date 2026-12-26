-- MySQL 8 | Run after setting up the students table in practicesqlall.sql.
USE practicesql;

-- Set 2. DISTINCT, patterns and grouped reports
-- 1. Unique cities outside Mumbai and Delhi
SELECT DISTINCT City FROM students
WHERE City NOT IN ('Mumbai', 'Delhi')
ORDER BY City;

-- 2. Unique city and gender pairs, girls first in each city
SELECT DISTINCT City, Gender FROM students
WHERE CGPA >= 7.5 AND City <> 'Ahmedabad'
ORDER BY City, Gender DESC;

-- 3. Apply both filters to either name prefix
SELECT Name, City, CGPA FROM students
WHERE CGPA >= 7 AND City <> 'Delhi'
  AND (Name LIKE 'A%' OR Name LIKE 'S%')
ORDER BY CGPA DESC;

-- 4. Second letter a, excluding names ending in n
SELECT Name, Gender, City, CGPA FROM students
WHERE CGPA BETWEEN 6.5 AND 9.5 AND City NOT IN ('Mumbai', 'Delhi')
  AND Name LIKE '_a%' AND Name NOT LIKE '%n'
ORDER BY CGPA DESC, Name;

-- 5. Unique pairs for students with ar or an in their names
SELECT DISTINCT City, Gender FROM students
WHERE (Name LIKE '%ar%' OR Name LIKE '%an%')
  AND Name NOT LIKE 'M%' AND CGPA >= 7
ORDER BY City, Gender;

-- 6. City averages for names containing a but starting with another letter
SELECT City, COUNT(*) AS Total_Students, AVG(CGPA) AS Avg_CGPA,
       MAX(CGPA) AS Highest_CGPA
FROM students
WHERE Name LIKE '%a%' AND Name NOT LIKE 'A%' AND CGPA >= 6.5
GROUP BY City
HAVING Total_Students >= 2
ORDER BY Avg_CGPA DESC;

-- 7. Both exclusions must hold for a student to qualify
SELECT City, COUNT(*) AS Total_Students, AVG(CGPA) AS Avg_CGPA,
       MAX(CGPA) AS Highest_CGPA, MIN(CGPA) AS Lowest_CGPA
FROM students
WHERE (Name LIKE '%a%' OR Name LIKE '%i%')
  AND Name NOT LIKE '%a' AND Name NOT LIKE '%n'
  AND CGPA BETWEEN 6 AND 10
GROUP BY City
HAVING Total_Students >= 2 AND Avg_CGPA > 7
ORDER BY Avg_CGPA DESC, Total_Students DESC;

-- 8. Rank cities by the spread between highest and lowest CGPA
SELECT City, COUNT(*) AS Total_Students, AVG(CGPA) AS Avg_CGPA,
       MAX(CGPA) AS Highest_CGPA, MIN(CGPA) AS Lowest_CGPA,
       MAX(CGPA) - MIN(CGPA) AS CGPA_Gap
FROM students
WHERE (Name LIKE '_a%' OR Name LIKE '__i%')
  AND Name NOT LIKE 'M%' AND Name NOT LIKE 'R%'
  AND City <> 'Mumbai' AND CGPA >= 6
GROUP BY City
HAVING Total_Students >= 2
ORDER BY CGPA_Gap, Avg_CGPA DESC;

-- 9. Top three city and gender groups by average CGPA
SELECT City, Gender, COUNT(*) AS Total_Students, AVG(CGPA) AS Avg_CGPA,
       MAX(CGPA) AS Highest_CGPA, MIN(CGPA) AS Lowest_CGPA,
       MAX(CGPA) - MIN(CGPA) AS CGPA_Gap
FROM students
WHERE CGPA BETWEEN 6.5 AND 10
  AND (Name LIKE '%a%' OR Name LIKE '%e%')
  AND Name NOT LIKE 'M%' AND Name NOT LIKE 'R%'
  AND City NOT IN ('Mumbai', 'Surat')
GROUP BY City, Gender
HAVING Total_Students >= 2 AND Avg_CGPA >= 7 AND CGPA_Gap <= 3
ORDER BY Avg_CGPA DESC, CGPA_Gap, Total_Students DESC
LIMIT 3;

-- 10. Most consistent groups by CGPA gap
SELECT City, Gender, COUNT(*) AS Total_Students, AVG(CGPA) AS Avg_CGPA,
       MAX(CGPA) AS Highest_CGPA, MIN(CGPA) AS Lowest_CGPA,
       MAX(CGPA) - MIN(CGPA) AS CGPA_Gap
FROM students
WHERE (Name LIKE '%a%' OR Name LIKE '%i%')
  AND Name NOT LIKE 'M%' AND Name NOT LIKE 'R%' AND Name NOT LIKE '%n'
  AND City <> 'Surat' AND CGPA BETWEEN 6 AND 10
GROUP BY City, Gender
HAVING Total_Students >= 2 AND Avg_CGPA >= 7.5 AND CGPA_Gap <= 2.5
ORDER BY CGPA_Gap, Avg_CGPA DESC, Total_Students DESC
LIMIT 3;

-- Set 3. Scholarships, enrollments and rankings
-- 1. Award the highest scholarship tier a student qualifies for
SELECT Name, City, CGPA,
       CASE
           WHEN CGPA >= 9 THEN 'Full Scholarship'
           WHEN CGPA >= 8 THEN '50% Scholarship'
           WHEN CGPA >= 7 THEN '25% Scholarship'
           WHEN CGPA < 7 THEN 'Not Eligible'
       END AS Scholarship
FROM students
WHERE City <> 'Delhi'
ORDER BY CGPA DESC;

-- 2. Count both performance categories without filtering out students
SELECT City, COUNT(*) AS Total_Students,
       SUM(CASE WHEN CGPA >= 8 THEN 1 ELSE 0 END) AS High_Performers,
       SUM(CASE WHEN CGPA < 8 THEN 1 ELSE 0 END) AS Other_Students,
       AVG(CGPA) AS Avg_CGPA
FROM students
GROUP BY City
HAVING Total_Students >= 3
ORDER BY High_Performers DESC;

-- Optional setup for exercises 3 and 4. Uncomment once on a fresh database.
-- Each row represents a course enrollment.
/*
CREATE TABLE courses (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Course_Name VARCHAR(100),
    Course_Fees INT,
    Enrollment_Date DATE,
    FOREIGN KEY (Student_ID) REFERENCES students(Sr_No)
);

INSERT INTO courses (Student_ID, Course_Name, Course_Fees, Enrollment_Date)
SELECT Sr_No,
       CASE MOD(Sr_No, 5)
           WHEN 1 THEN 'Data Science'
           WHEN 2 THEN 'AI & ML'
           WHEN 3 THEN 'Cyber Security'
           WHEN 4 THEN 'Data Analytics'
           ELSE 'Web Development'
       END,
       CASE MOD(Sr_No, 5)
           WHEN 1 THEN 60000
           WHEN 2 THEN 75000
           WHEN 3 THEN 55000
           WHEN 4 THEN 45000
           ELSE 40000
       END,
       DATE_ADD('2025-01-01', INTERVAL (Sr_No * 10) DAY)
FROM students
ORDER BY Sr_No
LIMIT 25;
*/

-- 3. Enrolled students with fees of at least INR 50,000
SELECT s.Name, s.City, s.CGPA, c.Course_Name, c.Course_Fees
FROM students AS s
INNER JOIN courses AS c ON s.Sr_No = c.Student_ID
WHERE s.CGPA >= 7 AND c.Course_Fees >= 50000 AND s.City <> 'Delhi'
ORDER BY c.Course_Fees DESC, s.CGPA DESC;

-- 4. Compare each fee against the average across all enrollments
SELECT s.Name, s.City, s.CGPA, c.Course_Name, c.Course_Fees
FROM students AS s
INNER JOIN courses AS c ON s.Sr_No = c.Student_ID
WHERE c.Course_Fees > (SELECT AVG(Course_Fees) FROM courses)
  AND s.CGPA >= 7 AND s.City <> 'Mumbai'
ORDER BY c.Course_Fees DESC, s.CGPA DESC;

-- 5. Top two ranks in each city, including ties
WITH ranked_students AS (
    SELECT Name, City, CGPA,
           DENSE_RANK() OVER (PARTITION BY City ORDER BY CGPA DESC) AS Student_Rank
    FROM students
    WHERE City <> 'Delhi' AND CGPA >= 7
)
SELECT * FROM ranked_students
WHERE Student_Rank <= 2
ORDER BY City, Student_Rank;

-- Bonus. Restart the ranking for each gender across eligible cities
WITH ranked_students AS (
    SELECT Name, City, Gender, CGPA,
           DENSE_RANK() OVER (PARTITION BY Gender ORDER BY CGPA DESC) AS Student_Rank
    FROM students
    WHERE City NOT IN ('Mumbai', 'Delhi') AND CGPA >= 7
)
SELECT * FROM ranked_students
WHERE Student_Rank <= 3
ORDER BY Gender, Student_Rank;
