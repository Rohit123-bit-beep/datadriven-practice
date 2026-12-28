with highest_paid_emp as (
select department , employee_id , emp_name , salary,
rank() over(partition by department order by salary desc) as rn
from employees
)

select A.* from highest_paid_emp A where A.rn<=10 order by A.department,A.salary desc
