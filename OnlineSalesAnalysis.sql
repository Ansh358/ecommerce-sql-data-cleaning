create database OnlineStore;

use OnlineStore;
create table Uncleaned_Customer_Sales(
	order_id varchar(50),
    customer_name varchar(50),
    email varchar(50),
    phone varchar(50),
    city varchar(20),
    state varchar(20),
    product_name varchar(50),
    category varchar(20),
    price varchar(50) ,
    quantity varchar(50),
    order_date varchar(50),
    delivery_date varchar(50),
    payment_method varchar(50),
    order_status varchar(50),
    rating varchar(50)
);
create table Customer_Sales(
	order_id varchar(50),
    customer_name varchar(50),
    email varchar(50),
    phone varchar(50),
    city varchar(20),
    state varchar(20),
    product_name varchar(50),
    category varchar(20),
    price varchar(50) ,
    quantity varchar(50),
    order_date varchar(50),
    delivery_date varchar(50),
    payment_method varchar(50),
    order_status varchar(50),
    rating varchar(50)
);
select * from Customer_Sales;

#To find Out Total number of rows#
select count(Order_id) as count_of from Customer_Sales;