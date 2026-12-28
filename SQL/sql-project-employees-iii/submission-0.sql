-- Write your query below
with tab as (select p.project_id, p.employee_id, e.experience_years from project p join employee e
on p.employee_id=e.employee_id)

select t1.project_id, t1.employee_id
from tab t1
where t1.experience_years=(select max(t2.experience_years) from tab t2 where t2.project_id=t1.project_id group by t2.project_id);