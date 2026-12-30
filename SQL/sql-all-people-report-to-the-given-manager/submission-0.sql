-- Write your query below
with recursive tab as (
    select e1.employee_id
    from employees e1
    where manager_id=1 and employee_id<>1
    union all
    select e2.employee_id
    from employees e2 join tab t
    on e2.manager_id=t.employee_id
)

select employee_id
from tab;