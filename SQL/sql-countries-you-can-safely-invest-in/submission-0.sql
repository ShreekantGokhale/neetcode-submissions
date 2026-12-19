-- Write your query below
with tab_glob_avg as (select avg(duration) as glob_avg from calls),

tab_per_co as (select id, p.name, p.phone_number, (select co.name from country co where co.country_code=left(p.phone_number,3)) as co_name 
from person p),

tab_co_duration as (select avg(duration) as co_duration, (select tpc.co_name from tab_per_co as tpc where tpc.id=c.caller_id) as country
from calls c
group by country)

select country
from tab_glob_avg,tab_co_duration
where co_duration>glob_avg;