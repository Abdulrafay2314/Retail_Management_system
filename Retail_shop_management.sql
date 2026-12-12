create Database Retail_Management_system;
use Retail_Management_system;
create table customers (
Customer_id int auto_increment primary key,
Customer_name varchar(100) not null,
Contact varchar(11),
City varchar(100));
describe customers;
insert into customers 
(Customer_name,Contact,City)
values
('Ali','0300222551','Karachi'),
('Abdul Rafay','03558866','Lahore'),
('Usman','095557766','Islamabad');
select*from customers;
select*from customers where City='Karachi';
select*from customers order by Customer_name ASC;
update customers set customer_name= 'Amaan' where Customer_id=1;
select*from customers;
create table products(
Product_id int auto_increment primary key not null,
Product_name varchar(100),
Catagory_id varchar(100),
Supplier_id varchar(100),
purchase_price int,
Selling_price int,
Stock_quantity varchar(100));
insert into products
(Product_name, Catagory_id, Supplier_id, Purchase_price, Selling_price, Stock_quantity)
values
('Air pods','AP101','MP101','1200','3000','20'),
('Power Bank10000mah','AP101','MP101', '3000','10000','15'),
('Charger','AP101','MP101','650','1450','30');
Select*from products;
update products set stock_quantity = stock_quantity-5 where product_id=1;
 select*from products;
 select*from products where stock_quantity<25;
 create table Sales (
 sales_id int auto_increment primary key,
 Product_id varchar(50),
 Customer_id varchar(50),
 Quantity varchar(50),
 Sales_price int,
 sale_date DATE  );
 insert into Sales
 (Product_id, Customer_id, Quantity, Sales_price, sale_date)
 values
 ('1','1','2','3000','2026-12-7'),
 ('2','2','2','5000','2026-12-7'),
 ('3','3','10','1000','2026-12-7'),
 ('4','4','1','22000','7-12-26');
 select*from sales;
 select*from customers inner join sales on customers.customer_id=sales.customer_id;
 select customer_name, sales_id, Quantity from customers inner join sales on customers.Customer_id=sales.Customer_id;
 select customer_name, Product_name, Quantity, Sales_price from customers inner join sales on customers.Customer_id=sales.Customer_id inner join products  on products.Product_id=sales.Product_id;
 select sales_id, product_id, customer_id from sales;
update sales set product_id= 
case
when product_id=1011 then 1
when product_id=1000 then 2
when product_id=1211 then 3
else product_id 
end
where sales_id between 9 and 16;
  select customer_name, Product_name, Quantity, Sales_price from customers inner join sales on customers.Customer_id=sales.Customer_id inner join products  on products.Product_id=sales.Product_id;
select* from sales;
select customer_id from sales group by customer_id;
select customer_id ,MIN(sales_price) from sales group by customer_id;
SELECT customer_id ,COUNT(Quantity) from sales group by Customer_id;
SELECT Customer_id, SUM(Quantity)
FROM sales
GROUP BY Customer_id
HAVING SUM(Quantity) > 10;
select customer_id,SUM(Quantity)from sales where Sales_price>1000 group by Customer_id Having SUM(Quantity)> 10;
select *from products where Selling_price >(select MAX(Selling_price) from products);
select Quantity, 
case
when Quantity >=10 then "High sales"
when Quantity >=5 then "LOW sales"
else "lOW SALES"
END AS sales_Staus
from sales;
create view High_sales as select* from sales where sales_price >1000;

create index idx_product on products(product_id);
show index from products;
show tables;
describe customers;
describe products;
describe sales;
select customer_name, product_name, Quantity from customers inner join sales on customers.customer_id = sales.customer_id inner join products on products.product_id=sales.product_id order by sales.Sales_price desc;
SELECT Customer_id, SUM(Sales_price)
FROM sales
GROUP BY Customer_id;
select customer_name, sum(sales_price) as total_sales
from customers inner join sales on customers.Customer_id= sales.Customer_id group by customers.Customer_id, customers.Customer_name;
select product_name, sum(sales_price) as Hi_Product
from products inner join sales on products.Product_id=sales.Product_id group by products.Product_name,products.Product_id;
select product_name, (selling_price - purchase_price) *sales.Quantity as Tp 
from products inner join sales on products.Product_id=sales.Product_id;
