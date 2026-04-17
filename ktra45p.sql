DROP DATABASE IF EXISTS ShopManager;
CREATE DATABASE ShopManager;
USE ShopManager;
create table categories(
 category_id varchar(50) primary key,
 category_name varchar(100) not null
 );
 
 create table products(
 product_id varchar(50) primary key,
 product_name varchar(100) not null,
 price decimal (18, 2),
 stock varchar(100),
 category_id varchar(50)
 );
 
 insert into products (product_name, price, stock, category_id)
 values
 ('Iphone 15', '25000000', 'Kho: 10', 'Danh mục: 1'),
 ('Samsung S23','Giá: 20000000', 'Kho: 5', 'Danh mục: 1'),
 ('Áo sơ mi nam','Giá: 500000', 'Kho: 50', 'Danh mục: 2'),
 ('Giày thể thao nam','Giá: 1200000', 'Kho: 20', 'Danh mục: 2');
 
 set sql_safe_updates = 0;
 
 update products
 set price = 25000000
 where product_name = 'Iphone 15';
 
 update products
 set price = price *1.1
 where product_id='1';
 
 update products
 set price = price *1.1
 where product_id = '2';
 
 delete from products
 where product_id = '4';
 
 delete from products
 where price < '1000000';
 
 SET SQL_SAFE_UPDATES = 1;

SELECT product_id, product_name, product_size, price 
FROM products;

SELECT product_id, product_name, product_size, price 
FROM products

WHERE stock > 15;
 