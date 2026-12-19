-- Write your query below
with tab as (select email, count(email)
from person
group by email
having count(email)>1)

select email from tab;