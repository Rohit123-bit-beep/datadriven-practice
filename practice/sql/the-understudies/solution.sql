with salary_ordering as (
  select department,salary,
  dense_rank() over(partition by department order by salary desc)
  as rn
  from employees 
),
cte2 as (
select department , 
salary as fifth_highest_salary 
from salary_ordering where rn=5
)

select distinct department,fifth_highest_salary from cte2 ;
