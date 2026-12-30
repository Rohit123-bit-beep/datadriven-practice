with events as (
  
  select started as event_time ,
    1 as change
  from batch_jobs
  where job_id is not null and started is not null
  
  union all
    
  select ended as event_time ,
    -1 as change
  from batch_jobs where job_id is not null 
  and ended is not null
  
),

grouped_events as (
  select event_time , sum(change) as change 
  from events group by event_time 
),

running_jobs as (
  select event_time , sum(change) over(order by event_time rows between unbounded preceding and current row )
  as running_sum
  from grouped_events
)

select max(running_sum) as peak from running_jobs
