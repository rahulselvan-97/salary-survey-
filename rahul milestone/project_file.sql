create database project;
use project;

select * from  salary_survey_cleaned;
select
    industry,
    gender,
    ROUND(AVG(Salary_USD ), 2) AS avg_salary
from 
    salary_survey_cleaned
GROUP BY 
    industry, gender;
SELECT 
    `Job Title`,
    SUM(`annual salary` + `additional monetary compensation`) AS total_compensation
FROM 
    salary_survey_cleaned
GROUP BY 
    `Job Title`;
    
    SELECT 
    `Highest Level of Education Completed`,
    ROUND(AVG(`Annual Salary`), 2) AS avg_salary,
    MIN(`Annual Salary`) AS min_salary,
    MAX(`Annual Salary`) AS max_salary
FROM 
    salary_survey_cleaned
GROUP BY 
    `Highest Level of Education Completed`;
    SELECT 
    `Industry`,
    `Years of Professional Experience Overall`,
    COUNT(*) AS employee_count
FROM 
    salary_survey_cleaned
GROUP BY 
    `Industry`, `Years of Professional Experience Overall`;
    
    
SELECT 
    `City`,
    `Industry`,
    ROUND(AVG(`Annual Salary`), 2) AS avg_salary
FROM 
    salary_survey_cleaned
GROUP BY 
    `City`, `Industry`;
SELECT VERSION();

SELECT 
    `country`,
    `job title`,
    `salary_usd`
FROM salary_survey_cleaned
WHERE (`country`, `salary_usd`) IN (
    SELECT 
        `country`, 
        MAX(`salary_usd`)
    FROM salary_survey_cleaned
    GROUP BY `country`
)
ORDER BY `country`;


SELECT 
    `job title`,
    `Years of Professional Experience Overall`,
    SUM(`Annual Salary` + `Additional Monetary Compensation`) AS total_compensation,
    AVG(`Annual Salary` + `Additional Monetary Compensation`) AS avg_total_compensation,
    COUNT(*) AS total_employees
FROM salary_survey_cleaned
GROUP BY `job title`, `Years of Professional Experience Overall`;

SELECT 
    `industry`,
    `gender`,
    `Highest Level of Education Completed`,
    ROUND(AVG(`salary_usd`), 2) AS avg_salary_usd
    FROM salary_survey_cleaned
GROUP BY 
    `industry`, 
    `gender`, 
    `Highest Level of Education Completed`
;


WITH cte AS (
  SELECT 
    `Age Range`, `Gender`, `Salary_USD`,
    ROW_NUMBER() OVER (PARTITION BY `Age Range`, `Gender` ORDER BY `Salary_USD`) rn,
    COUNT(*) OVER (PARTITION BY `Age Range`, `Gender`) cnt
  FROM salary_survey_cleaned
)
SELECT 
  `Age Range`, `Gender`,
  ROUND(AVG(`Salary_USD`), 2) AS Median_Salary
FROM cte
WHERE rn BETWEEN FLOOR((cnt + 1)/2) AND CEIL((cnt + 1)/2)
GROUP BY `Age Range`, `Gender`;


SELECT 
    `gender`,
    ROUND(
        (SUM(CASE WHEN `Additional Monetary Compensation` > 0 THEN 1 ELSE 0 END) 
        / COUNT(*)) * 100, 
    2) AS percentage_with_compensation
FROM salary_survey_cleaned
GROUP BY `gender`;


SELECT 
  gender,
  ROUND(AVG(`Additional Monetary compensation` > 0) * 100, 2) AS percent_with_comp
FROM salary_survey_cleaned
GROUP BY gender;


