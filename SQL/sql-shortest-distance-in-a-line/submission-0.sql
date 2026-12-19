-- Write your query below
select min(dist) as shortest
from (select t1.x, t2.x, abs(t1.x-t2.x) as dist
from point t1,point t2 where t1.x<>t2.x) t ;
