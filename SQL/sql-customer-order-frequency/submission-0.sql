-- Write your query below

select t1.customer_id, name
from (select customer_id, extract(month from order_date) as mon, extract(year from order_date) as yr, sum(price*quantity) as spend
from orders o join product p
on o.product_id=p.product_id
where extract(month from order_date)=6 and extract(year from order_date)=2020
group by customer_id, extract(month from order_date), extract(year from order_date)
having sum(price*quantity)>=100) t1 join customers c
on t1.customer_id=c.customer_id
intersect
select t2.customer_id, name
from (select customer_id, extract(month from order_date) as mon, extract(year from order_date) as yr, sum(price*quantity) as spend
from orders o join product p
on o.product_id=p.product_id
where extract(month from order_date)=7 and extract(year from order_date)=2020
group by customer_id, extract(month from order_date), extract(year from order_date)
having sum(price*quantity)>=100) t2 join customers c
on t2.customer_id=c.customer_id;