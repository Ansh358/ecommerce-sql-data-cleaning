#1 To find Out Total number of rows#
select count(Order_id) as count_of from customer_sales;

#2 To find out null values of all the Columns
select sum(case when city is null or trim(city)='' then 1 else 0 end)  as cityc,
sum(case when state is null or trim(state)='' then 1 else 0 end) as statc,
sum(case when product_name is null or trim(product_name)='' then 1 else 0 end) as product_namec,
sum(case when category is null or trim(category)='' then 1 else 0 end) as categoryc,
sum(case when price is null or trim(price)='' then 1 else 0 end) as pricec,
sum(case when quantity is null or trim(quantity)='' then 1 else 0 end) as quantityc,
sum(case when order_date is null or trim(order_date)='' then 1 else 0 end) as order_datec,
sum(case when delivery_date is null or trim(delivery_date)='' then 1 else 0 end) as delivery_datec,
sum(case when payment_method is null or trim(payment_method)='' then 1 else 0 end) as payment_methodc,
sum(case when order_status is null or trim(order_status)='' then 1 else 0 end) as order_statusc,
sum(case when rating is null or trim(rating)='' then 1 else 0 end) as ratingc
from customer_sales;

;
#3 Email Issues
select * from customer_sales
where email not like '%@%.%';

#4 Phone Number Issue
select * from customer_sales
where phone regexp '[^0-9]';

#5 Price Issue
select distinct price
from customer_sales
where price regexp '[^0-9]';

#6 Quantity issue
SELECT *, COUNT(*) OVER () AS total_invalid_rows
FROM customer_sales
WHERE quantity <= 0 OR quantity IS NULL;

#7 Rating Issue
select *,count(*) over() as Total_null from customer_sales
where rating not between 1 and 5 or rating is null;

#8 Date Format Issue
select distinct order_date from customer_sales;
select distinct delivery_date from customer_sales;

#9 Business Issues
SELECT *, COUNT(*) OVER() AS Total_issues
FROM customer_sales
WHERE delivery_date <= order_date OR delivery_date IS NULL;

#10 Duplicate value issues
select order_id,count(*) as countt
from customer_sales
group by order_id
having countt >1;