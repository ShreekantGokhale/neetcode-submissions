-- Write your query below
select actor_id, director_id
from (select actor_id, director_id, count(timestamp)
from actor_director
group by actor_id, director_id
having count(timestamp)>=3) t;