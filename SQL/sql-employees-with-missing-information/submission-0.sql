-- Write your query below
with tab as (select employees.employee_id as e, name, salary
from employees left join salaries
on employees.employee_id=salaries.employee_id
union
select salaries.employee_id as e, name, salary
from employees right join salaries
on employees.employee_id=salaries.employee_id) 

select e as employee_id
from tab
where name is null or salary is null
order by employee_id;