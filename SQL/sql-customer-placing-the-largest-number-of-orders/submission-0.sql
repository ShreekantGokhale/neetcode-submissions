-- Write your query below
with t as (select customer_number, count(*) as freq
from orders
group by customer_number)

select customer_number
from t 
where freq = (select max(freq) from t);
