With cte1 as (
select d.department_name, e.name , e.salary
from employee e inner join department d 
on e.department_id=d.department_id),
cte2 as (
select *, dense_rank() over(partition by department_name order by salary desc) as rnk from cte1)
select department_name, name, salary 
from cte2 
where rnk<=3
order by department_name asc ,salary desc, name asc
