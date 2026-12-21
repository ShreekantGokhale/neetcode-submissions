-- Write your query below
with tab as (
select 'wimbledon' as tournament ,wimbledon as player_id, count(wimbledon) as c
from championships
group by wimbledon
union all
select 'fr_open' as tournament ,fr_open as player_id, count(fr_open) as c
from championships
group by fr_open
union all
select 'us_open' as tournament ,us_open as player_id, count(us_open) as c
from championships
group by us_open
union all
select 'au_open' as tournament ,au_open as player_id, count(au_open) as c
from championships
group by au_open)
-- select * from tab;
select t.player_id, p.player_name, sum(c) as grand_slams_count
from tab t join players p on t.player_id=p.player_id
group by t.player_id, p.player_name;