SELECT * FROM hr.hr_2;
SELECT * FROM hr.hr_1;

SHOW COLUMNS FROM hr.hr_1;
SHOW COLUMNS FROM hr.hr_2;


SELECT COUNT(*) AS row_count      # ROW Count hr1 table
FROM hr.hr_1;

select COUNT(*) as row_count      # row count hr2 table
from hr.hr_2;

/*                 KPI's
1)  Average Attrition rate for all Departments

2)  Average Hourly rate of Male Research Scientist

3)  Attrition rate Vs Monthly income stats

4)  Average working years for each Department

5)  Job Role Vs Work life balance

6)  Attrition rate Vs Year since last promotion relation  */

# 1)  Average Attrition rate for all Departments
SELECT Department, AVG(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS AttritionRate     
FROM hr.hr_1
GROUP BY Department;
/* CASE statement is used to convert the values 'Yes' and 'No' in the Attrition column into numerical values (1 and 0) so that the average attrition rate can be calculated.
   If Attrition is 'Yes', it assigns a value of 1; otherwise, it assigns a value of 0.  /*
   
   

# 2)  Average Hourly rate of Male Research Scientist
select avg(HourlyRate) as AvgHourlyRate
from hr.hr_1
WHERE Gender = 'Male' AND JobRole = 'Research Scientist';


# 3)  Attrition rate Vs Monthly income stats
SELECT 
    hr_1.Attrition, 
    AVG(hr_2.MonthlyIncome) AS AvgMonthlyIncome, 
    MIN(hr_2.MonthlyIncome) AS MinMonthlyIncome, 
    MAX(hr_2.MonthlyIncome) AS MaxMonthlyIncome
FROM 
    hr.hr_1 hr_1
JOIN 
    hr.hr_2 hr_2 ON hr_1.EmployeeNumber = hr_2.`Employee ID`
GROUP BY 
    hr_1.Attrition
LIMIT 0, 1000;



#4)  Average working years for each Department
SELECT 
    hr1.Department, 
    AVG(hr2.TotalWorkingYears) AS AvgTotalWorkingYears
FROM 
    hr.hr_1 hr1
JOIN 
    hr.hr_2 hr2 ON hr1.EmployeeNumber = hr2.`Employee ID`
GROUP BY 
    hr1.Department;
    
    
#5) Job Role Vs Work life balance
SELECT 
    hr1.JobRole,
    AVG(hr2.WorkLifeBalance) AS AvgWorkLifeBalance
FROM 
    hr.hr_1 hr1
JOIN 
    hr.hr_2 hr2 ON hr1.EmployeeNumber = hr2.`Employee ID`
GROUP BY 
    hr1.JobRole;
    
    
    
#6)  Attrition rate Vs Year since last promotion relation 
SELECT 
    hr2.YearsSinceLastPromotion,
    COUNT(CASE WHEN hr1.Attrition = 'Yes' THEN 1 END) AS AttritionCount,
    COUNT(*) AS TotalEmployees,
    ROUND(COUNT(CASE WHEN hr1.Attrition = 'Yes' THEN 1 END) / COUNT(*) * 100, 2) AS AttritionRate
FROM 
    hr.hr_1 hr1
JOIN 
    hr.hr_2 hr2 ON hr1.EmployeeNumber = hr2.`Employee ID`
GROUP BY 
    hr2.YearsSinceLastPromotion
ORDER BY 
    hr2.YearsSinceLastPromotion;
    
    
/*AS AttritionCount: Counts the number of employees with attrition ('Yes') for each YearsSinceLastPromotion group.
 This gives the number of employees who have left the company.
 Calculates the attrition rate by dividing the AttritionCount by TotalEmployees, multiplying by 100 to get a percentage, and rounding to two decimal places./*



