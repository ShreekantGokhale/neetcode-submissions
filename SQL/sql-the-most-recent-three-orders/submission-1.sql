-- Write your query below
select c.name as customer_name, t.customer_id, t.order_id, t.order_date
from (select customer_id, order_id, order_date, dense_rank() over 
(partition by customer_id order by order_date desc) as rnk
from orders) t join customers c
on t.customer_id=c.customer_id
where rnk<=3
order by customer_name, customer_id, order_date desc;