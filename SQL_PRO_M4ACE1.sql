Select 
gender, 
race, 
department,
COUNT(id) Over (Partition By department) As Total_Staff_By_Dept
From HR_Data;