SELECT * FROM "HR Attrition analysis" LIMIT 5;

#1.Overall attrition count & rate 
SELECT
     "Attrition",
	 COUNT (*) AS Employee_count,
	 ROUND(COUNT(*)*100.0 / SUM(COUNT(*)) OVER(),2) AS attrition_rate_pct
FROM "HR Attrition analysis"
GROUP BY "Attrition"
ORDER BY attrition_rate_pct desc;

#2.Department wise attrition
SELECT
     "Department",
	 COUNT(*) AS total_employees,
	 SUM(CASE WHEN "Attrition" = 'YES' THEN 1 ELSE 0 END) AS Employee_Attrition_Count,
	 ROUND (SUM(CASE WHEN "Attrition" = 'YES' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Employee_Attrition_pct
FROM "HR Attrition analysis"
GROUP BY  "Department"
ORDER BY Employee_Attrition_pct DESC;

#3.job role wise attrition
SELECT
     "Job_Role",
	 COUNT(*) AS total_job_roles,
	 SUM(CASE WHEN "Attrition" = 'YES' THEN 1 ELSE 0 END) AS Employee_Attrition_Count,
     ROUND (SUM(CASE WHEN "Attrition" = 'YES' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Employee_Attrition_pct
FROM "HR Attrition analysis"
GROUP BY "Job_Role"
ORDER BY Employee_Attrition_pct DESC;

#4.overtime impact on attrition
SELECT
     "Over_Time",
	 "Attrition",
	 count(*) as total_employess,
	 ROUND( COUNT(*)*100.0/SUM(COUNT(*))OVER(PARTITION BY "Over_Time"), 2) AS pct_within_over_time
FROM "HR Attrition analysis"
GROUP BY "Over_Time","Attrition"
ORDER BY "Over_Time","Attrition" ;
	 
#5.Age group wise attrition
SELECT
    CASE
        WHEN "Age" < 25              THEN 'Under 25'
        WHEN "Age" BETWEEN 25 AND 34 THEN '25-34'
        WHEN "Age" BETWEEN 35 AND 44 THEN '35-44'
        WHEN "Age" BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*),
    2) AS age_attrition_pct
FROM "HR Attrition analysis"
GROUP BY age_group
ORDER BY age_attrition_pct DESC;

#6.Department wise head_count & avg monthly income
SELECT
     "Department",
	 COUNT(*) AS Employee_count,
	 ROUND(AVG("Monthly_Income"), 2) AS avg_monthly_income,
	 MAX("Monthly_Income") AS max_income,
	 MIN("Monthly_Income") AS min_income
FROM "HR Attrition analysis"
GROUP BY  "Department"
ORDER BY avg_monthly_income desc;
	 
#7.Job_role wise salary camparison
SELECT
     "Job_Role",
	 COUNT(*) AS Employees_count,
	 ROUND(AVG("Monthly_Income"), 2) AS avg_monthly_income,
	 ROUND(AVG("Percent_Salary_Hike"), 2) AS Percent_Salary_Hike
FROM "HR Attrition analysis"
GROUP BY "Job_Role"
ORDER BY avg_monthly_income DESC;
	 
#8.Job level wise distribution
SELECT
     "Job_Level",
	 COUNT(*) AS Employees_count,
	 ROUND(AVG("Monthly_Income"), 2) AS AVG_Monthly_income,
	 ROUND(AVG("Years_At_Company"), 2)  AS AVG_Years_At_Company
FROM "HR Attrition analysis"
GROUP BY "Job_Level"
ORDER BY "Job_Level";

#9.Education field VS department mapping
SELECT
     "Education_Field",
	 "Department",
	 COUNT(*) AS "Employees_count"
FROM "HR Attrition analysis"
GROUP BY  "Education_Field","Department"
ORDER BY "Education_Field","Employees_count" DESC;
	 
#10. AVG satisfaction scroes by department
SELECT
     "Department",
	 ROUND(AVG("Environment_Satisfaction"), 2) AS Avg_Environment_Satisfaction,
	 ROUND(AVG("Job_Satisfaction"), 2) AS Avg_Job_Satisfaction,
	 ROUND(AVG("Relationship_Satisfaction"), 2) AS Avg_Relationship_Satisfaction,
	 ROUND(AVG("Work_Life_Balance"), 2) AS Avg_Work_Life_Balance
FROM "HR Attrition analysis"
GROUP BY "Department"
ORDER BY Avg_Job_Satisfaction;

#11.Low satisfaction employees who left
SELECT
     "Job_Role",
	 "Department",
	 COUNT(*) AS At_risk_employees
FROM  "HR Attrition analysis"
WHERE "Attrition" = 'Yes'
  AND  "Job_Satisfaction" <= 2
GROUP BY "Job_Role", "Department"
ORDER BY at_risk_employees DESC;

#12.Work-life balance vs attrition
SELECT
    "Work_Life_Balance",
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2)                                                     AS attrition_rate_pct
FROM "HR Attrition analysis"
GROUP BY "Work_Life_Balance"
ORDER BY "Work_Life_Balance";

#13.Overtime + low satisfaction combined risk
SELECT
    "Over_Time",
    "Job_Satisfaction",
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)   AS attrition_count
FROM "HR Attrition analysis"
GROUP BY "Over_Time", "Job_Satisfaction"
ORDER BY "Over_Time", "Job_Satisfaction";

#14.Travel frequency vs satisfaction
SELECT
    "Business_Travel",
    ROUND(AVG("Job_Satisfaction"), 2) AS avg_job_satisfaction,
    ROUND(AVG("Work_Life_Balance"), 2) AS avg_work_life_balance,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM "HR Attrition analysis"
GROUP BY "Business_Travel"
ORDER BY "avg_job_satisfaction";

#15.Overall retention rate
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'No' THEN 1 ELSE 0 END)    AS retained_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)   AS attrited_employees,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'No' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2)                                                     AS retention_rate_pct
FROM"HR Attrition analysis";

#16.Average tenure by department
SELECT
    "Department",
    ROUND(AVG("Years_At_Company"), 2) AS avg_years_at_company,
    ROUND(AVG("Total_Working_Years"), 2) AS avg_total_experience,
    ROUND(AVG("Years_Since_Last_Promotion"), 2) AS avg_years_since_promotion
FROM "HR Attrition analysis"
GROUP BY "Department"
ORDER BY avg_years_at_company DESC;

#17.High performer attrition (CTE)
WITH high_performers AS (
    SELECT *
    FROM  "HR Attrition analysis"
    WHERE "Performance_Rating" = 4
)
SELECT
    "Department",
    COUNT(*) AS high_performer_count,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)   AS high_performer_attrition,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2)                                                     AS attrition_rate_pct
FROM "high_performers"

#18.Stock option impact on retention
SELECT
    "Stock_Option_Level",
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate_pct
FROM "HR Attrition analysis"
GROUP BY "Stock_Option_Level"
ORDER BY "Stock_Option_Level";

#20.Salary hike vs attrition (CTE + CASE)
WITH hike_buckets AS (
    SELECT *,
        CASE
            WHEN "Percent_Salary_Hike" < 12  THEN 'Low (< 12%)'
            WHEN "Percent_Salary_Hike" <= 17 THEN 'Medium (12-17%)'
            ELSE 'High (> 17%)'
        END AS hike_category
    FROM "HR Attrition analysis"
)
SELECT
    hike_category,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END)   AS attrition_count,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2)                                                     AS attrition_rate_pct
FROM hike_buckets
GROUP BY hike_category
ORDER BY attrition_rate_pct DESC;


#21. Training impact on performance & retention
SELECT
    "Training_Times_LastYear",
    ROUND(AVG("Performance_Rating"), 2) AS avg_performance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) AS attrition_count,
    ROUND(
        SUM(CASE WHEN "Attrition" = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
    2)                                                     AS attrition_rate_pct
FROM "HR Attrition analysis"
GROUP BY "Training_Times_LastYear"
ORDER BY "Training_Times_LastYear";
