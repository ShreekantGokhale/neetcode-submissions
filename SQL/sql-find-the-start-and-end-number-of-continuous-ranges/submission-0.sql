-- Write your query below
with tab as (select log_id, lead(log_id,1,-10) over (order by log_id) as next, 
lag(log_id,1,-10) over (order by log_id) as prev 
from logs), 
start_tab as (select log_id from tab
where prev+1<>log_id),
end_tab as (select log_id from tab
where log_id+1<>next)

select s.log_id as start_id, min(e.log_id) as end_id
from start_tab s join end_tab e
on s.log_id<=e.log_id
group by s.log_id
order by start_id;

