with tab1 as (select delivery_id, customer_id, 
(case when customer_pref_delivery_date=order_date then 'immediate'
else 'scheduled' end)as type
from delivery),
tab2 as (select count(delivery_id) as total from delivery),
tab3 as (select count(delivery_id) as req from tab1 where type='immediate')

-- select round((sum(req)/sum(total))*100,2) as immediate_percentage
select round((req::numeric/total)*100,2) as immediate_percentage
from tab2,tab3;
-- select * from tab1;