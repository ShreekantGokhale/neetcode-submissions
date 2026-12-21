-- Write your query below
select t1.id, (case when t1.p_id is not null then 
(case when (select count(id) from tree t2 where t2.p_id=t1.id)>0 then 'Inner' else 'Leaf' end) else 'Root' end) as type
from tree t1;