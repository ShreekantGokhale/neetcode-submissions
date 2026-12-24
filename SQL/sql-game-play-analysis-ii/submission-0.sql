-- Write your query below
select a1.player_id, a1.device_id
from activity a1
where a1.event_date = (select min(a2.event_date) from activity a2 where
a2.player_id=a1.player_id );