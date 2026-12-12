-- Write your query below
with tab1 as (select sale_date, sold_num as apple_sold from sales
where fruit='apples'),
tab2 as (select sale_date, sold_num as orange_sold from sales
where fruit='oranges')

select tab1.sale_date, apple_sold-orange_sold as diff
from tab1 join tab2
on tab1.sale_date = tab2.sale_date
order by tab1.sale_date;