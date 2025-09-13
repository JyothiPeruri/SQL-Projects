-- 1. Load the dataset.
create schema hospital_project;

-- 2. Display all the columns and their data types.
describe hospital_analysis;

-- 3. Display the total count of records
SELECT 
    COUNT(*) AS 'total_records'
FROM
    hospital_analysis; 

-- 4. Display all unique records and their count.
SELECT DISTINCT
    *
FROM
    hospital_analysis;

 -- 5. Display the top 10 records from the table.
SELECT 
    *
FROM
    hospital_analysis
LIMIT 10;

-- 6. Display the bottom 10 records from the table.
SELECT 
    *
FROM
    hospital_analysis
ORDER BY patient_id DESC
LIMIT 10;


-- 7. Display 10 random records from the table.
SELECT 
    *
FROM
    hospital_analysis
ORDER BY RAND()
LIMIT 10;

-- 8. Display all records without null values and their count.
SELECT 
    *
FROM
    hospital_analysis
WHERE
    date IS NOT NULL
        AND patient_id IS NOT NULL
        AND patient_gender IS NOT NULL
        AND patient_gender IS NOT NULL
        AND patient_age IS NOT NULL
        AND patient_sat_score IS NOT NULL
        AND patient_first_inital IS NOT NULL
        AND patient_last_name IS NOT NULL
        AND patient_race IS NOT NULL
        AND patient_admin_flag IS NOT NULL
        AND patient_waittime IS NOT NULL
        AND department_referral IS NOT NULL;


SELECT 
    COUNT(*) `count_of_not_null`
FROM
    hospital_analysis
WHERE
    date IS NOT NULL
        AND patient_id IS NOT NULL
        AND patient_gender IS NOT NULL
        AND patient_gender IS NOT NULL
        AND patient_age IS NOT NULL
        AND patient_sat_score IS NOT NULL
        AND patient_first_inital IS NOT NULL
        AND patient_last_name IS NOT NULL
        AND patient_race IS NOT NULL
        AND patient_admin_flag IS NOT NULL
        AND patient_waittime IS NOT NULL
        AND department_referral IS NOT NULL;

-- 9. Display all records where `patient_first_name` starts with "r", "k", "m", "g", or "s"
SELECT 
    *
FROM
    hospital_analysis
WHERE
    patient_first_inital LIKE '%r' OR 'k%'
        OR 'm%'
        OR 'g%'
        OR 's%';

-- 10.  Display all records where `patient_first_name` does not start with "p", "r", "m", or "n".
SELECT 
    *
FROM
    hospital_analysis
WHERE
    patient_first_inital NOT LIKE 'P%'
        AND patient_first_inital NOT LIKE 'R%'
        AND patient_first_inital NOT LIKE 'M%'
        AND patient_first_inital NOT LIKE 'N%';

-- 11. Display all records where `patient_first_name` does not start with "a", "e", "i", "o", or "u" and does not end with "a", "e", "i", "o", or "u"

SELECT *
FROM hospital_analysis
WHERE patient_first_inital NOT LIKE 'a%'
  AND patient_first_inital NOT LIKE 'e%'
  AND patient_first_inital NOT LIKE 'i%'
  AND patient_first_inital NOT LIKE 'o%'
  AND patient_first_inital NOT LIKE 'u%'
  AND patient_first_inital NOT LIKE '%a'
  AND patient_first_inital NOT LIKE '%e'
  AND patient_first_inital NOT LIKE '%i'
  AND patient_first_inital NOT LIKE '%o'
  AND patient_first_inital NOT LIKE '%u';

-- 12. Display the record with the longest waiting time.
SELECT *
FROM hospital_analysis
ORDER BY patient_waittime DESC
LIMIT 1;

-- 13 Display the record with the shortest waiting time.
SELECT 
    *
FROM
    hospital_analysis
ORDER BY patient_waittime
LIMIT 1;

-- 14. Display records showing average and total waiting time sorted by age from lower to higher.
SELECT 
    AVG(patient_waittime) `average_time`,
    SUM(patient_waittime) `total_waiting_time`
FROM
    hospital_analysis
GROUP BY patient_age
ORDER BY patient_age ASC;

-- 15. Display records showing the average, maximum, minimum, and total waiting time grouped by gender
SELECT 
    patient_gender,
    AVG(patient_waittime) `average`,
    MAX(patient_waittime) `max`,
    MIN(patient_waittime) `min`
FROM
    hospital_analysis
GROUP BY patient_gender;

-- 16. Create new columns for year, month, and day from the date column.
alter table hospital_analysis
add column pat_year int after date,
add column pat_month int after pat_year,
add column pat_day int after pat_month;

set sql_safe_updates=0;
update hospital_analysis
SET pat_year = YEAR(date),
    pat_month = MONTH(date),
    pat_day = DAY(date);
    
set sql_safe_updates=1;

-- 17. Display records where `patient_age` is not above 20 and not below 45, gender is not male, and waiting time is between 20 and 49, and count these records.
SELECT 
    COUNT(*)
FROM
    hospital_analysis
WHERE
    patient_age BETWEEN 20 AND 45
        AND patient_gender != 'M'
        AND patient_waittime BETWEEN 20 AND 49;

-- 18. Display the total age for each `department_referral` where the age is above 15 and show records where the sum of age is above 100
SELECT 
    department_referral, SUM(patient_age) `total_age`
FROM
    hospital_analysis
WHERE
    patient_age > 15
GROUP BY department_referral
HAVING SUM(patient_age) > 100;

-- 19.  Remove all records with null values and find the remaining record count
alter table hospital_analysis;
DELETE FROM hospital_analysis 
WHERE
    date IS NULL OR pat_year IS NULL
    OR pat_month IS NULL
    OR pat_year IS NULL
    OR patient_id IS NULL
    OR patient_gender IS NULL
    OR patient_age IS NULL
    OR patient_sat_score IS NULL
    OR patient_first_inital IS NULL
    OR patient_last_name IS NULL
    OR patient_race IS NULL
    OR patient_admin_flag IS NULL
    OR patient_waittime IS NULL
    OR department_referral IS NULL;

SELECT 
    COUNT(*) `remaining_records`
FROM
    hospital_analysis;
    

    
    
    -- 20. Display all records where the year is 2020 and the month is between 1 and 7
SELECT 
    *
FROM
    hospital_analysis
WHERE
    pat_year = 2020
        AND pat_month BETWEEN 1 AND 7; 
        
	-- 21. Change the value of `patient_admin_flag` from 0 to Yes and from 1 to No.


alter table hospital_analysis
modify column patient_admin_flag VARCHAR(3);
UPDATE hospital_analysis 
SET 
    patient_admin_flag = CASE
        WHEN patient_admin_flag = 0 THEN 'Yes'
        WHEN patient_admin_flag = 1 THEN 'No'
        ELSE patient_admin_flag
    END;




