use job_data;
-- Which specific job titles command the highest average yearly salaries?
select 
job_title_short, 
round(avg(salary_year_avg),2) as average_yearly_salary 
from job_postings_fact
where salary_year_avg is not null
group by job_title_short
order by average_yearly_salary desc;
-- Which technical skills are employers asking for the most in Data Analyst job postings?
-- demand count among job_postings
with data_analyst_ids as (
select
job_id
from job_postings_fact
where job_title_short = "Data Analyst"),
analyst_skills as (
select 
data_analyst_ids.job_id,
skills_dim.skills
from data_analyst_ids
left join skills_job_dim on data_analyst_ids.job_id=skills_job_dim.job_id
left join skills_dim on skills_job_dim.skill_id=skills_dim.skill_id)
select
skills,
count(*) as demand
from analyst_skills
group by skills
having skills is not null
order by demand desc
limit 20;
-- Which technical skills are employers asking for the most in Data Analyst job postings?
-- demand percentage among all skills
with data_analyst_ids as (
select
job_id
from job_postings_fact
where job_title_short = "Data Analyst"),
analyst_skills as (
select 
data_analyst_ids.job_id,
skills_dim.skills
from data_analyst_ids
left join skills_job_dim on data_analyst_ids.job_id=skills_job_dim.job_id
left join skills_dim on skills_job_dim.skill_id=skills_dim.skill_id),
demands as (
select
skills,
count(*) as demand
from analyst_skills
group by skills
having skills is not null),
total_analyst_jobs as (
select 
count(job_id) as analyst_jobs
from data_analyst_ids)
select 
skills,
demand,
round(((demand*100.0)/analyst_jobs),2) as demand_percentage
from demands
cross join total_analyst_jobs
order by demand desc
limit 20;
-- Which skills occur most frequently among the 500 highest-paying Data Analyst job postings?
with highest_salary_analyst as (
select 
job_id
from job_postings_fact
where job_title_short = "Data Analyst" and salary_year_avg is not null
order by salary_year_avg desc
limit 500),
top_analyst_skills as (
select 
highest_salary_analyst.job_id,
skills_dim.skills
from highest_salary_analyst
left join skills_job_dim on highest_salary_analyst.job_id=skills_job_dim.job_id
left join skills_dim on skills_job_dim.skill_id=skills_dim.skill_id)
select
skills,
count(*) as demand
from top_analyst_skills
group by skills
having skills is not null
order by demand desc
limit 20;
-- What are the 20 most optimal skills to learn—meaning they are both high in demand and high in average salary?
with data_analyst_ids as (
select
job_id
from job_postings_fact
where job_title_short = "Data Analyst"),
analyst_skills as (
select 
data_analyst_ids.job_id,
skills_dim.skills
from data_analyst_ids
left join skills_job_dim on data_analyst_ids.job_id=skills_job_dim.job_id
left join skills_dim on skills_job_dim.skill_id=skills_dim.skill_id),
demands as (
select
skills,
count(*) as demand
from analyst_skills
group by skills
having skills is not null),
ranking_1 as (
select
skills,
demand,
dense_rank() over(order by demand desc) as rnk1
from demands
where demand >=100),
skill_wise_average_salary as (
select
job_postings_fact.job_title_short,
skills_dim.skills,
round(avg(job_postings_fact.salary_year_avg),2) as average_salary
from skills_dim
left join skills_job_dim on skills_dim.skill_id=skills_job_dim.skill_id
left join job_postings_fact on skills_job_dim.job_id=job_postings_fact.job_id
group by skills_dim.skills, job_postings_fact.job_title_short
having job_postings_fact.job_title_short = "Data Analyst" and skills_dim.skills is not null),
ranking_2 as (
select skills,
average_salary,
dense_rank() over(order by average_salary desc) as rnk2
from skill_wise_average_salary),
optimal_ranking as (
select
ranking_1.skills,
ranking_1.demand,
ranking_2.average_salary,
((0.7*rnk1)+(0.3*rnk2)) as optimal_rnk
from ranking_1
inner join ranking_2 on ranking_1.skills=ranking_2.skills)
select
skills,
demand,
average_salary,
row_number() over(order by optimal_rnk asc) as optimality_rank
from optimal_ranking
limit 20;