select lower(page_url) as page_url , count(*) as cnt
from page_views 
where page_url is not null 
group by lower(page_url)
order by cnt desc
