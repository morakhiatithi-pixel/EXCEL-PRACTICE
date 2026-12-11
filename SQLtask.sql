create database retail;
use retail;
create table products(
ProductID int primary key,
ProductName varchar(100) not null,
Category varchar(100),
SubCategory varchar(100) not null,
Quantity int check(Quantity>0),
UnitPrice decimal(10, 2) check (UnitPrice>0)
);

insert into products
values
(101, 'ABCD', 'Electronics', 'Smart Phone', 3, 150000),
(102, 'EFGH', 'Furniture', 'Office Chair', 2, 30000),
(103, 'IJKL', 'Electronics', 'Head Phones', 10, 50000),
(104, 'MNOP', 'Furniture', 'Home Furniture', 5, 200000),
(105, 'QRST', 'Clothes', 'Shirts', 30, 20000);

select * from products

alter table products add revenue decimal(10, 2); 

update products 
set revenue = Quantity*UnitPrice;

select ProductName, Category, Revenue from Products
where category = 'furniture';

select ProductName, Category, Revenue from Products order by revenue desc, category;

select Productname, SubCategory from products where ProductName like '%o%';

select * from products
order by category, SubCategory desc;

select category, sum(revenue) as total_revenue from products group by category having sum(revenue)>600000
order by total_revenue desc;

insert into products
values
(106, 'B2B', 'Smartphone', 'Smart Phone', 3, 150000,4500000),
(107, 'B2C', 'Office Chair', 'Office Chair', 2, 30000, 60000),
(108, 'B2B', 'Head Phones', 'Head Phones', 10, 50000, 500000),
(109, 'B2C', 'Home Furniture', 'Home Furniture', 5, 200000,1000000),
(110, 'B2C', 'Shirts', 'Shirts', 30, 20000, 600000);

select category, sum(revenue) as total_sales from products group by category order by sum(revenue) desc
offset 2 rows fetch next 3 rows only;

