with cte as (
  select user_id , year(transaction_date) as revenue_year , month(transaction_date) as revenue_month
  , sum(total_amount) as revenue from transactions group by user_id , year(transaction_date),
  month(transaction_date)
),

cte2 as (
  select C.user_id , C.revenue_year , C.revenue_month , C.revenue ,
  lag(C.revenue_year) over(partition by C.user_id order by C.revenue_year,C.revenue_month) as 
  prev_year ,
  lag(C.revenue_month) over(partition by C.user_id order by C.revenue_year,C.revenue_month) as 
  prev_month,
  lag(C.revenue) over(partition by C.user_id order by C.revenue_year,C.revenue_month) as 
  prev_revenue
  
  from cte C 
  
 )
 
 select A.user_id , A.revenue_year , A.revenue_month , A.revenue,
  case when ((A.revenue_year=A.prev_year) and (A.revenue_month-A.prev_month)=1) or
 ((A.revenue_year - A.prev_year)=1 and (A.revenue_month-A.prev_month)=11) or (A.revenue_year - A.prev_year) = 1
AND (A.revenue_month - A.prev_month) = -11 then A.revenue-A.prev_revenue
 else A.revenue end as revenue_change
 from cte2 A
