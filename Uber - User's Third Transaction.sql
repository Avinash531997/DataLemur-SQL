With cte1 as (
select user_id, spend, transaction_date,
DENSE_RANK()over(partition by user_id order by transaction_date asc) as rnk
from transactions
)
select user_id, spend, transaction_date from cte1
where rnk=3
