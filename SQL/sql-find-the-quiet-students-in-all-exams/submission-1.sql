-- Write your query below
with tab as (select exam_id, max(score) as max_marks, min(score) as min_marks
from exam
group by exam_id),
tab1 as (select distinct e.student_id, e.exam_id, score, max_marks, min_marks
from exam e join tab
on e.exam_id=tab.exam_id
where score=max_marks or score=min_marks
order by student_id)

select student_id, s.student_name
from student s
where student_id not in (select student_id from tab1) and student_id in (select student_id from exam);