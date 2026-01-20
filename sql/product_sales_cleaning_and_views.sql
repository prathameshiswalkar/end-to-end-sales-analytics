-- Creating database product_sales--
 
create database product_sales;
use product_sales;

-- Creating table sales-- 

create table sales(
Order_ID int,
Order_Date	varchar(20) ,
Customer_Name varchar(30),
City varchar(30),
State varchar(15),
Region	varchar(15),
Country varchar(15),
Category varchar(20),
Sub_Category	varchar(20),
Product_Name	varchar(30),
Quantity	int,
Unit_Price 	 double ,
Revenue 	double,
Profit double);
select * from sales;

-- Loading data into table -- 
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Converting Order_date column type from varchar to date -- 
update sales
set OrderDate = str_to_date(Order_date, '%Y-%m-%d')
where Order_date is not null;


alter table sales
add column OrderDate date;

alter table sales
drop column Order_date;
alter table sales
change column OrderDate Order_date DATE;

-- Understanding data --   
describe sales;

alter table sales
modify column Order_date date after Order_ID;

-- Adding year and month column for better analysis --
alter table sales
add order_year int,
add order_month int;

update sales
set order_year = year(Order_date),
order_month = month(Order_date);

alter table sales
modify column order_month int after order_year;

select * from sales;

-- Creating view for Sales by product -- 
create view vw_ps as
select Product_Name , sum(Quantity) as Total_Quantity, round(sum(Revenue),2) Total_Sales , round(sum(Profit),2) as Total_Profit
from sales 
group by Product_Name;

select * from vw_ps;

-- Creating view for monthly sales trend -- 
create view vw_ms as 
select order_year, order_month, round(sum(revenue),2) as monthly_sales
from sales
group by order_year , order_month;

select * from vw_ms;