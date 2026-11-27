with orders as (select * from {{ ref('stg_orders') }}),
payments as (select order_id, sum(amount) as order_amount from {{ ref('stg_payments') }} group by 1),
customers as (select * from {{ ref('stg_customers') }})

select
    c.customer_id,
    c.first_name,
    c.last_name,
    count(o.order_id)                  as number_of_orders,
    min(o.order_date)                  as first_order_date,
    max(o.order_date)                  as most_recent_order_date,
    coalesce(sum(p.order_amount), 0)   as lifetime_value
from customers c
left join orders o   on o.customer_id = c.customer_id
left join payments p on p.order_id = o.order_id
group by 1, 2, 3