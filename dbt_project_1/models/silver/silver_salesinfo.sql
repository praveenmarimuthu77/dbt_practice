With sales As 
(
    select sales_id,product_sk,customer_sk,gross_amount,payment_method
    , {{ multiply('unit_price','quantity')}} as Final_Price 
    from 
    {{ ref('bronze_sales') }}

), 
products as 
(
    select  product_sk, category
    from
    {{ ref('bronze_product') }}
    ),

customer as
(
    select customer_sk,loyalty_tier,gender from {{ ref('bronze_customers') }}
)
, joined as (
Select sales.sales_id,sales.gross_amount,sales.Final_Price,sales.payment_method,products.category,customer.gender
from sales
join 
products on sales.product_sk=products.product_sk
join
customer on sales.customer_sk= customer.customer_sk)


select Category,gender,sum(gross_amount) as total_sales from joined group by gender,category order by total_sales desc  