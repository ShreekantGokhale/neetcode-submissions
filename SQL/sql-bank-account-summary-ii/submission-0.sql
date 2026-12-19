-- Write your query below
with tab as (select name, u.account, sum(amount) as balance
from users u join transactions t
on u.account=t.account
group by u.account
having sum(amount)>10000)

select name, balance
from tab;
