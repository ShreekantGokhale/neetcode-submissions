-- Write your query below
with frnds as (
    select user2_id as user_id from friendship where user1_id=1
    union
    select user1_id as user_id from friendship where user2_id=1),
page_likes as (
    select page_id from likes where user_id=1
)

select distinct page_id as recommended_page
from frnds join likes on frnds.user_id=likes.user_id
where page_id not in (select page_id from page_likes);