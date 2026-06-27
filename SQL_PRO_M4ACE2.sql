WITH CTE_Staff_Status AS (
Select 
gender, 
race,
department,
id,
CASE 
WHEN termdate IS NULL THEN 'Active'
WHEN Convert(date, termdate) <= Cast(getdate() As date) THEN 'Terminated'
WHEN Convert(date, termdate) > Cast(getdate() As date) THEN 'Contract Staff'
ELSE 'Not Defined'
END AS Staff_Contract_Status
From 
HR_Data
)
SELECT 
gender,
race,
department,
Staff_Contract_Status,
Count(id) AS No_Of_Staff
From CTE_Staff_Status
Where Staff_Contract_Status = 'Active'
Group  By 
gender,
race,
department,
Staff_Contract_Status;