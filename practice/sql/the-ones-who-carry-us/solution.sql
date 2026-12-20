with jo as (select p.*,t.*
from products p join transactions t on p.product_id = t.product_id)

select product_name,sum(quantity),sum(total_amount) from jo 
group by product_name,product_id
having sum(total_amount) >= 100
order by sum(total_amount) desc
