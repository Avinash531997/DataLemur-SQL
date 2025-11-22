with cte1 as (
select *, dense_rank() over(order by salary DESC) as rnk 
from employee)
select distinct salary as second_highest_salary from cte1 where rnk=2
