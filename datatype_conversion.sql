

alter table customer_sales
modify order_id int;

alter table customer_sales
modify customer_name varchar(100),
modify phone varchar(15),
MODIFY city VARCHAR(50),
MODIFY state VARCHAR(58),

MODIFY product_name VARCHAR(100),
MODIFY category VARCHAR(50),

MODIFY price DECIMAL(10,2),
MODIFY quantity INT,

MODIFY order_date DATE,
MODIFY delivery_date DATE,

MODIFY payment_method VARCHAR(20),
MODIFY order_status VARCHAR(28),

MODIFY rating INT;

#

DESCRIBE customer_sales;
describe uncleaned_customer_sales;
select sum(price*quantity) as revenue
from customer_sales;

select * from customer_sales;