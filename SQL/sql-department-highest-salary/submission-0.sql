-- Write your query below
select department, employee, salary 
-- select *
from (select d.name as department, e.name as employee, salary, 
    rank() over (partition by department_id order by salary desc) as rnk
from employee e join department d on e.department_id=d.id) t
where rnk=1;