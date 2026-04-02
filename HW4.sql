-- tạo bảng mẫu
create table customers(
	customer_id serial primary key,
	customer_name varchar(50) not null,
	city varchar(50) not null
);

create table orders(
	order_id serial primary key,
	customer_id serial references customers(customer_id),
	order_date date,
	total_price decimal(10,2)
);

create table order_items (
	item_id serial primary key,
	order_id serial references orders(order_id),
	product_name varchar(100),
	quantity int,
	price decimal(10,2)
);

-- insert dữ liệu mẫu
insert into customers (customer_name, city) values
	('Nguyễn Văn A','Hà Nội'),
	('Trần Thị B','Đà Nẵng'),
	('Lê Văn C','Hồ Chí Minh'),
	('Phạm Thị D','Hà Nội');

insert into orders(order_id, customer_id, order_date, total_price) values
	(101,1,'2024-12-20',3000),
	(102,2,'2025-01-05',1500),
	(103,1,'2025-02-10',2500),
	(104,3,'2025-02-15',4000),
	(105,4,'2025-03-01',800);

insert into order_items(order_id, product_name,quantity, price) values
	(101, 'Laptop Dell', 2, 1500),
    (102, 'IPhone 15', 1, 1500),
    (103, 'Bàn học gỗ', 5, 500),
    (104, 'IPhone 15', 4, 1000);

-- ALIAS:
-- Hiển thị danh sách tất cả các đơn hàng với các cột:
-- Tên khách (customer_name)
-- Ngày đặt hàng (order_date)
-- Tổng tiền (total_amount)
select 
	c.customer_name as "Tên Khách",
	o.order_date as "Ngày đặt hàng",
	o.total_price as "Tổng tiền" 
from customers c 
join orders o on c.customer_id = o.customer_id
-- Aggregate Functions:
-- Tính các thông tin tổng hợp:
-- Tổng doanh thu (SUM(total_amount))
-- Trung bình giá trị đơn hàng (AVG(total_amount))
-- Đơn hàng lớn nhất (MAX(total_amount))
-- Đơn hàng nhỏ nhất (MIN(total_amount))
-- Số lượng đơn hàng (COUNT(order_id))
select sum(total_price),AVG(total_price),MAX(total_price),min(total_price),count(order_id) from orders
-- GROUP BY / HAVING:
-- Tính tổng doanh thu theo từng thành phố
-- chỉ hiển thị những thành phố có tổng doanh thu lớn hơn 10.000
select c.city,sum(total_price) as total_revenue
from orders o join customers c on o.customer_id = c.customer_id
group by c.city
having sum(total_price) > 10000
-- JOIN:
-- Liệt kê tất cả các sản phẩm đã bán, kèm:
-- Tên khách hàng
-- Ngày đặt hàng
-- Số lượng và giá
-- (JOIN 3 bảng customers, orders, order_items)
select oi.product_name,c.customer_name,o.order_date,oi.quantity,oi.price 
from orders o join customers c on o.customer_id = c.customer_id
join order_items oi on oi.order_id = o.order_id
-- Subquery:
-- Tìm tên khách hàng có tổng doanh thu cao nhất.
-- Gợi ý: Dùng SUM(total_amount) trong subquery để tìm MAX
select c.customer_id, c.customer_name from customers c join orders o on o.customer_id = c.customer_id
group by c.customer_id
having sum(o.total_price) = (
	select max(customer_total) 
	from (
		select sum(total_price) as customer_total
		from orders
		group by customer_id
	)
);