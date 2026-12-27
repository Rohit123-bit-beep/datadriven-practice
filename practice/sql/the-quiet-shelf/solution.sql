select A.product_id , A.product_name , A.category 
from products A left join transactions B 
on A.product_id = B.product_id
where B.product_id is null
