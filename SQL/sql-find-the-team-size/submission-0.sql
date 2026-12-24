-- Write your query below
with tab as (
    select team_id, count(employee_id) as team_size
    from employee
    group by team_id
)

select employee_id, team_size
from tab join employee
on tab.team_id=employee.team_id;