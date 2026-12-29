-- Write your query below
select user_id, max(visit_diff) as biggest_window
from (select user_id, visit_date, lead(visit_date, 1, '2021-1-1') over (partition by user_id order by visit_date)-visit_date as visit_diff
from user_visits) t
group by user_id
order by user_id;