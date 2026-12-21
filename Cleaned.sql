create database Clean;
use Clean;
show tables;
select * from orders;
## TOTAL ORDERS
select count(*) as total_orders from orders;
## TOTAL SALES
select sum(Net_Amount) as total_sales from orders;
## TOP PRODUCT
select product,sum(Net_Amount) as sales from orders group by product order by sales desc;
## TOP CITY
select city,sum(Net_Amount) as sales from orders group by city order by sales desc;
## MONTH SALES
select month,sum(Net_Amount) as sales from orders group by month;
## HIGHEST PROFIT PRODUCT
select product,sum(profit_margin) as profit from orders group by product order by profit desc;
## PAYMENT MODE DISTRIBUTION
select payment_mode,count(*) as total_orders from orders group by payment_mode;
## CANCELLED ORDERS
SELECT * FROM ORDERS WHERE ORDER_STATUS="CANCELLED";




