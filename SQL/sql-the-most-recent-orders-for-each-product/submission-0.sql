-- Write your query below

-- select order_id, rank() over (partition by product_id order by )

with recent_date as (select product_id, max(order_date) as recent
from orders group by product_id)

select product_name, o.product_id, order_id, o.order_date
from recent_date rd join products p
on rd.product_id=p.product_id join orders o on p.product_id=o.product_id
where o.order_date=recent
order by product_name, product_id, order_id;