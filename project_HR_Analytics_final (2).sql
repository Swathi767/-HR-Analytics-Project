use hr_project;

select * from hr_1;
select * from hr_2;

select * from hr_1 hr1
join  hr_2 hr2
on  hr1.EmployeeNumber = hr2.EmployeeID;

-- Q1
select department , concat(round(avg(attrition_rate)*100,2),"%")  Avg_attrition_rate from hr_1 
join  hr_2 
on  hr_1.EmployeeNumber = hr_2.EmployeeID
group by department;

-- Q2
select jobrole , gender , Avg(hourlyrate) Avg_HourlyRate from hr_1
where jobrole = "Research Scientist" and gender = "Male"
group by jobrole;

-- Q3
select attrition , sum(monthlyincome) Total_monthly_income from hr_1 hr1
join  hr_2 hr2
on  hr1.EmployeeNumber = hr2.EmployeeID
group by attrition ;

-- Q4 
select department , round(avg(Totalworkingyears),2) Average_Working_Year from hr_1 hr1
join  hr_2 hr2
on  hr1.EmployeeNumber = hr2.EmployeeID
group by department;

-- Q5
select jobrole , sum(worklifebalance) Worklifebalance from hr_1 hr1
join  hr_2 hr2
on  hr1.EmployeeNumber = hr2.EmployeeID
group by jobrole;

-- Q6 
select yearssincelastpromotion , sum(attrition_rate) attrition_Rate from hr_1 hr1
join  hr_2 hr2
on  hr1.EmployeeNumber = hr2.EmployeeID
group by yearssincelastpromotion
order by yearssincelastpromotion asc;