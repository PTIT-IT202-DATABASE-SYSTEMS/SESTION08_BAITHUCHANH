create database sales_management_system;
use sales_management_system;

create table customers(
	cus_id int primary key auto_increment,
    cus_name varchar(100) not null,
    email varchar(100) unique,
    gender int,
    dob date,
    customer_type varchar(20)
);

create table category(
	cat_id int primary key auto_increment,
    cat_name varchar(100) not null
);

create table products(
	pro_id int primary key auto_increment,
    pro_name varchar(100) not null,
    pro_price decimal(10,2),
    cat_id int,
    foreign key(cat_id) references category(cat_id)
);

create table orders(
	order_id int primary key auto_increment,
    cus_id int,
    order_date date,
    foreign key(cus_id) references customers(cus_id)
);

create table order_detail(
	order_detail_id int primary key auto_increment,
    order_id int,
    pro_id int,
    quantity int,
    order_price decimal(10,2),
    foreign key(order_id) references orders(order_id),
    foreign key(pro_id) references products(pro_id)
);

insert into customers(cus_name,email,gender,dob,customer_type)
values
('Nguyen Van A','a@gmail.com',1,'2000-05-10','VIP'),
('Tran Thi B','b@gmail.com',0,'1998-03-15','Normal'),
('Le Van C','c@gmail.com',1,'2003-11-20','VIP'),
('Pham Thi D','d@gmail.com',0,'1995-09-09','Normal'),
('Hoang Van E','e@gmail.com',1,'2001-01-01','VIP');

insert into category(cat_name)
values
('Điện tử'),
('Thời trang'),
('Gia dụng'),
('Thể thao'),
('Sách');

insert into products(pro_name,pro_price,cat_id)
values
('Laptop',2000,1),
('Điện thoại',1500,1),
('Áo thun',25,2),
('Nồi cơm điện',80,3),
('Giày thể thao',120,4),
('Tai nghe',200,1);

insert into orders(cus_id,order_date)
values
(1,'2026-05-01'),
(2,'2026-05-02'),
(3,'2026-05-03'),
(1,'2026-05-04'),
(5,'2026-05-05');

insert into order_detail(order_id,pro_id,quantity,order_price)
values
(1,1,1,2000),
(1,6,2,200),
(2,3,3,25),
(3,2,1,1500),
(4,4,1,80),
(5,5,2,120);

update products
set pro_price = 2200
where pro_id = 1;

update customers
set email = 'abc@gmail.com'
where cus_id = 2;

delete from order_detail
where order_detail_id = 6;

select cus_name,email,
case
	when gender = 1 then 'Nam'
    else 'Nữ'
end as gender_text
from customers;

select *,
(year(now()) - year(dob)) as age
from customers
order by age asc
limit 3;

select *
from orders o
join customers c
on o.cus_id = c.cus_id;

select c.cat_name,count(p.pro_id) as total_product
from category c
join products p
on c.cat_id = p.cat_id
group by c.cat_id
having total_product >= 2;

select *
from products
where pro_price > (
	select avg(pro_price)
    from products
);

select *
from customers
where cus_id not in (
	select cus_id
    from orders
);

select c.cat_name,
sum(od.quantity * od.order_price) as total_revenue
from category c
join products p
on c.cat_id = p.cat_id
join order_detail od
on p.pro_id = od.pro_id
group by c.cat_id
having total_revenue > (
	select avg(tmp.revenue)
    from(
		select sum(quantity * order_price) as revenue
        from order_detail
        group by order_id
    ) tmp
) * 1.2;

select *
from products p
where pro_price = (
	select max(pro_price)
    from products
    where cat_id = p.cat_id
);

select cus_name
from customers
where customer_type = 'VIP'
and cus_id in(
	select o.cus_id
    from orders o
    where o.order_id in(
		select od.order_id
        from order_detail od
        where od.pro_id in(
			select p.pro_id
            from products p
            where p.cat_id in(
				select cat_id
                from category
                where cat_name = 'Điện tử'
            )
        )
    )
);