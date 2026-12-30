with cte as (
  select task_name , logical_date ,
  lag(logical_date) over(partition by task_name order by logical_date)
  as prev_healthy_date
  from pipeline_runs
  where task_name is not null and logical_date is not null
  and run_state in ('success','skipped')
)


select task_name,logical_date
from cte
where timestampdiff(day,prev_healthy_date,logical_date)>1
