with cte as (
  select A.product_category,A.sale_date , sum(A.revenue) as total_revenue from store_sales_raw A where A.product_category is not null 
  and A.sale_date is not null and dayofweek(A.sale_date) not in (1,7) group by A.product_category , A.sale_date
)

select product_category , sale_date , (sum(total_revenue) 
over(partition by product_category order by sale_date RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW))
/
(count(*) 
over(partition by product_category order by sale_date RANGE BETWEEN INTERVAL 6 DAY PRECEDING AND CURRENT ROW))

as rolling_avg_revenue

from cte 
order by product_category , rolling_avg_revenue desc
