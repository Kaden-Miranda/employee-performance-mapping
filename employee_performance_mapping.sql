 
USE employee;
SHOW TABLES;

SELECT * FROM `emp_record_table dataset`;
SELECT * FROM `data_science_team dataset`;
SELECT * FROM `proj_table dataset`;

SELECT 
EMP_ID,
FIRST_NAME,
LAST_NAME,
GENDER,
DEPT
FROM `emp_record_table dataset`;

SELECT 
EMP_ID,
FIRST_NAME,
LAST_NAME,
GENDER, 
DEPT,
EMP_RATING
FROM `emp_record_table dataset`
WHERE EMP_RATING < 2;

SELECT 
EMP_ID,
FIRST_NAME,
LAST_NAME,
GENDER, 
DEPT,
EMP_RATING
FROM `emp_record_table dataset` 
WHERE EMP_RATING >4;

SELECT
EMP_ID,
FIRST_NAME,
LAST_NAME,
GENDER, 
DEPT,
EMP_RATING
FROM `emp_record_table dataset` 
WHERE EMP_RATING BETWEEN 2 AND 4;

SELECT 
  CONCAT(FIRST_NAME, ' ', LAST_NAME) AS NAME
  FROM `emp_record_table dataset`
  WHERE DEPT = 'FINANCE';
  
  SELECT 
    manager.EMP_ID,
    manager.FIRST_NAME, 
    manager.LAST_NAME,
	manager.ROLE,
    COUNT(employee.EMP_ID) AS NUMBER_OF_REPORTERS
    FROM `emp_record_table dataset` AS manager
    JOIN `emp_record_table dataset` AS employee
      ON manager.EMP_ID = employee.MANAGER_ID
	GROUP BY
    manager.EMP_ID,
    manager.FIRST_NAME, 
    manager.LAST_NAME,
	manager.ROLE;
    
    SELECT * 
    FROM `emp_record_table dataset`
    where DEPT = 'HEALTHCARE'
     
     UNION
      SELECT *
      FROM `emp_record_table dataset`
      WHERE DEPT = 'FINANCE';
      
SELECT
  EMP_ID,
  FIRST_NAME,
  LAST_NAME,
  GENDER, 
  DEPT,
  EMP_RATING,
  MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS MAX_DEPT_RATING
  FROM `emp_record_table dataset`;
  
  SELECT
    ROLE, 
    MIN(SALARY) AS MINIMUM_SALARY,
    MAX(SALARY) AS MAXIMUM_SALARY
    FROM `emp_record_table dataset`
    GROUP BY ROLE;
    
    SELECT 
     EMP_ID,
     FIRST_NAME,
     LAST_NAME,
     EXP,
     RANK () OVER (ORDER BY EXP DESC) AS EXPERIENCE_RANK
     FROM `emp_record_table dataset`;
     
     CREATE OR REPLACE VIEW employee_country_view AS
     SELECT
      EMP_ID,
      FIRST_NAME,
      LAST_NAME,
      COUNTRY,
      CONTINENT,
      SALARY 
      FROM `emp_record_table dataset`
      WHERE SALARY > 6000;
      
      SELECT *
      FROM employee_country_view;
      
      SELECT *
      FROM `emp_record_table dataset` 
      WHERE EMP_ID IN (
      SELECT EMP_ID
      FROM `emp_record_table dataset`
      WHERE EXP > 10
      );
      
      DELIMITER //
      
      CREATE FUNCTION expected_job_profile(employee_exp INT)
      RETURNS VARCHAR (50)
      DETERMINISTIC 
      BEGIN
      DECLARE expected_role VARCHAR(50);
      
      IF employee_exp <= 2 THEN
       SET expected_role = 'JUNIOR DATA SCIENTIST';
	  ELSEIF employee_exp <= 5 THEN
       SET expected_role = 'ASSOCIATE DATA SCIENTIST';
	  ELSEIF employee_exp <= 10 THEN
       SET expected_role = 'SENIOR DATA SCIENTIST';
	  ELSEIF employee_exp <= 12 THEN
      SET expected_role = 'LEAD DATA SCIENTIST';
       ELSEIF employee_exp <= 16 THEN
	  SET expected_role = 'MANAGER';
      ELSE
       SET expected_role = 'NOT DEFINED';
       END IF;
       
       RETURN expected_role;
       END//
       
       DELIMITER ;
       
       SELECT
       EMP_ID
       FIRST_NAME,
       LAST_NAME,
       EXP,
       ROLE,
       expected_job_profile(EXP) AS EXPECTED_ROLE,
	   CASE 
        WHEN UPPER(TRIM(ROLE)) = expected_job_profile(EXP)
        THEN 'MATCH'
        ELSE 'MISMATCH'
        END AS PROFILE_STATUS
        FROM `data_science_team dataset`;
        
        SELECT
         EMP_ID,
         FIRST_NAME,
         LAST_NAME,
         SALARY,
         EMP_RATING,
         0.05 * SALARY * EMP_RATING AS BONUS
         FROM `emp_record_table dataset`;
         
         SELECT
          CONTINENT,
          COUNTRY,
          AVG(SALARY) AS AVERAGE_SALARY
          FROM `emp_record_table dataset`
          GROUP BY
          CONTINENT,
          COUNTRY
          ORDER BY
          CONTINENT,
          COUNTRY;
          
          
