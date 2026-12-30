-- Write your query below
with recursive total_tasks as (
    select task_id, subtasks_count, 1 as subtask_id
    from tasks
    union all
    select task_id, subtasks_count, subtask_id+1
    from total_tasks
    where subtask_id<subtasks_count
)
select task_id, subtask_id
from total_tasks
where (task_id, subtask_id) not in (select task_id, subtask_id from executed);