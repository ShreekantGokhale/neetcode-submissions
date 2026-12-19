-- Write your query below
select seat_id
from (select seat_id, free, lead(free,1,Null) over (order by seat_id) as plus_1,
lag(free,1,Null) over (order by seat_id) as minus_1
from cinema) t
where free=1 and (plus_1=1 or minus_1=1);