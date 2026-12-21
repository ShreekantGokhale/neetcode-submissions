-- Write your query below
-- select distinct(account_id)
select distinct l2.account_id
from log_info l1 join log_info l2
on l1.account_id=l2.account_id and
l1.ip_address<>l2.ip_address and (l2.login between l1.login and l1.logout);