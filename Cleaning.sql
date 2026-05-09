
#1 Fix date format issues for rder_date
Update customer_sales
set order_date = 
case 
	when order_date like "%-%-%"
		THEN str_to_date(order_date,"%d-%m-%Y")
    when order_date like "%/%/%"
		then str_to_date(order_date,"%Y/%m/%d")
    when order_date regexp "^[A-Za-z]"
		then str_to_date(order_date,"%M %d %Y")
	else null
end;

#2 Fix date format issues for rder_date
select distinct(delivery_date) from customer_sales;
Update customer_sales
set delivery_date = 
case 
	when delivery_date like "%-%-%"
		THEN str_to_date(delivery_date,"%d-%m-%Y")
    when delivery_date like "%/%/%"
		then str_to_date(delivery_date,"%Y/%m/%d")
	else null
end;

#3 Remove Duplicates
DELETE FROM customer_sales
WHERE order_id IN (
SELECT order_id
FROM(
SELECT order_id,
ROW_NUMBER() OVER(
PARTITION BY order_id
ORDER BY order_date ASC
) AS rn
FROM customer_sales) t

WHERE rn > 1
);

#4 Replace empty values in delivery_date
Update customer_sales
set delivery_date = date_add(order_date,interval 5 day)
where delivery_date is null;

#5 Clean Name
update customer_sales
set customer_name = concat(
upper(left(trim(customer_name),1)),
lower(substring(trim(customer_name),2))
);

#6 Email issues
update customer_sales
set email = lower(trim(email));
delete from customer_sales
where email not like "%@%.%";

#7 Clean Phone column
update customer_sales
set phone = regexp_replace(phone,"[^0-9]","");

#8 Standardize City
update customer_sales
set city = upper(trim(city));

#9 Standardize Category
update customer_sales
set category = upper(trim(category));

#10 clean price

update customer_sales
set price = regexp_replace(price, '[^0-9]',"");

#11 fix quantiy

update customer_sales
set quantity=1
where quantity is null or quantity <= 0;

#12 fix rating
update customer_sales
set rating =1 
WHERE rating not between 1 and 5;