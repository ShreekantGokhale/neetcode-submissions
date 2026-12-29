-- Write your query below
with cust_ord as (select distinct customer_id, product_id, count(product_id) over (partition by customer_id,product_id) as freq from orders)

-- select * from cust_ord;
select t.customer_id, t.product_id, p.product_name
from ( select customer_id, product_id, rank() over (partition by customer_id order by freq desc) as rnk
from cust_ord) t join products p
on t.product_id=p.product_id
where rnk=1 and
t.customer_id in (select customer_id from customers) and
p.product_name is not null;