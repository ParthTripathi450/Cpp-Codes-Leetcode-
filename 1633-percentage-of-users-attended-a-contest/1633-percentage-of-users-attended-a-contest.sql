# Write your MySQL query statement below
select distinct contest_id, 
round((count(*)over(partition by contest_id)/(select count(*)from Users))*100,2)
as percentage
from Register

order by percentage desc, contest_id asc