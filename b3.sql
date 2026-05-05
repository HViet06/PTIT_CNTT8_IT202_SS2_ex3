create database b3;
use b3;

create table customers (
    customer_id int primary key,
    customer_name varchar(100) not null,
    email varchar(100) unique
);
create table orders (
    order_id int primary key,
    order_date date default(current_date()),
    total_amount decimal(10,2) check (total_amount >= 0),
    customer_id int not null,
	foreign key (customer_id) references customers(customer_id)
);

/*
bảng customer là bảng cha có mã khách hàng và thông tin cơ bản
customer_id là khóa chính
bảng order có mã đơn hàng, ngày đặt, tổng tiền, mã khách hàng, order_id là khóa chính
liên kết tới khách hàng customer_id có ràng buộc khóa ngoại customer_id từ bảng order tới customer_id của bảng customer 

*/