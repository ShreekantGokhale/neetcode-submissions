-- Write your query below
with tab1 as (select distinct from_id from calls),
tab2 as (select distinct to_id from calls),

-- select tab1.from_id, tab2.to_id, count(*) as call_count, sum(duration) as total_duration
-- from tab1,tab2,calls 
-- where calls.from_id = tab1.from_id and calls.to_id = tab2.to_id and tab1.from_id < tab2.to_id
-- group by tab1.from_id, tab2.to_id;

tab3 as (select (case when tab1.from_id<tab2.to_id then tab1.from_id else tab2.to_id end) as person1,
(case when tab1.from_id>tab2.to_id then tab1.from_id else tab2.to_id end) as person2, duration
from tab1,tab2,calls
where tab1.from_id=calls.from_id and tab2.to_id=calls.to_id)

select person1, person2, count(duration) as call_count, sum(duration) as total_duration
from tab3
group by person1, person2;