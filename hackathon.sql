create database test;
use test;
create table properties (
	property_id varchar(5) primary key,
    property_name varchar(100) not null unique,
    location varchar(100) not null,
    price_per_night decimal(10, 2) not null,
    status varchar(20) not null check(status in ('available', 'booked', 'maintenance'))
);
create table guests (
	guest_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null,
    guest_type varchar(50) not null check(guest_type in ('regular', 'vip', 'member'))
);
create table bookings (
	booking_id int primary key auto_increment,
    property_id varchar(5) not null,
    foreign key (property_id) references properties(property_id),
    guest_id varchar(5) not null,
    foreign key (guest_id) references guests(guest_id),
    check_in_date date not null,
    check_out_date date not null,
    total_price decimal(10, 2)
);
create table services (
	service_id int primary key auto_increment,
    booking_id int not null,
    foreign key (booking_id) references bookings(booking_Id),
    service_name varchar(100) not null,
    service_fee decimal(10, 2) not null,
    service_date date not null
);
alter table bookings
add unique(property_id, check_in_date);
insert properties values
('P01', 'Sunrise Villa', 'Đà Lạt', 2000000, 'available'),
('P02', 'Ocean View Apartment', 'Đà Nẵng', 1500000, 'booked'),
('P03', 'Green Garden Homestay', 'Hà Nội', 800000, 'available'),
('P04', 'Mountain Retreat', 'Sa Pa', 1200000, 'booked'),
('P05', 'City Central Studio', 'TP HCM', 1000000, 'maintenance');
insert guests values
('G01', 'Nguyễn Văn Nam', 'nam.nv@gmail.com', '0912345678', 'vip'),
('G02', 'Trần Thị Lan', 'lan,tt@gmail.com', '0987654321', 'regular'),
('G03', 'Lê Minh Quang', 'quang.lm@gmail.com', '0978123456', 'member'),
('G04', 'Phạm Bảo Châu', 'chau.pb@gmail.com', '0909876543', 'regular'),
('G05', 'Hoàng Anh Đức', 'duc.ha@gmail.com', '0911222333', 'vip');
insert bookings(property_id, guest_id, check_in_date, check_out_date, total_price) values
('P01', 'G01', '2025-11-01', '2025-11-05', 8000000),
('P02', 'G02', '2025-11-10', '2025-11-12', 3000000),
('P03', 'G03', '2025-11-15', '2025-11-16', 800000),
('P04', 'G01', '2025-11-20', '2025-11-25', 6000000),
('P01', 'G04', '2025-12-01', '2025-12-05', 8000000),
('P02', 'G05', '2025-12-10', '2025-12-15', 7500000);
insert services(booking_id, service_name, service_fee, service_date) values
(1, 'Ăn sáng', 200000, '2025-11-02'),
(1, 'Giặt là', 100000, '2025-11-03'),
(2, 'Thuê xe máy', 150000, '2025-11-11'),
(4, 'Ăn sáng', 200000, '2025-11-21');
update properties
set price_per_night = price_per_night * 1.1
where property_id = 'P01';
update guests
set guest_type = 'member'
where guest_id = 'G02';
set sql_safe_updates = 0;
delete from services
where service_fee < 150000;
set sql_safe_updates = 1;
alter table properties
modify price_per_night decimal(10, 2) not null check(price_per_night > 0);
alter table properties
modify status varchar(20) not null check(status in ('available', 'booked', 'maintenance')) default 'available';
alter table properties
add rating int check(rating between 1 and 5);
select property_name, price_per_night
from properties
where price_per_night between 1000000 and 2000000;
select full_name, email
from guests
where full_name like '%n%';
select property_id, property_name, location
from properties
order by price_per_night asc;
select booking_id, total_price
from bookings
order by total_price desc
limit 3;
select property_name, location
from properties
limit 3
offset 1;
set sql_safe_updates = 0;
update bookings
set total_price = total_price * 0.95
where check_in_date < '2025-11-15';
set sql_safe_updates = 1;
update properties
set location = upper(location);
delete from guests
where guest_id not in (
	select guest_id
    from bookings
);
select b.booking_id, g.full_name, p.property_name, b.check_in_date
from guests g
inner join bookings b on b.guest_id = g.guest_id
inner join properties p on p.property_id = b.property_id
where g.guest_type = 'vip';
select p.property_name, count(b.property_id)
from properties p
left join bookings b on p.property_id = b.property_id
group by p.property_name;
select location, sum(b.total_price)
from properties p
left join bookings b on p.property_id = b.property_id
group by p.location;
select p.property_name, count(b.guest_id)
from guests g
inner join bookings b on b.guest_id = g.guest_id
inner join properties p on p.property_id = b.property_id
group by p.property_name
having count(b.guest_id) >= 2;
select property_name
from properties
where price_per_night > (
	select avg(price_per_night)
    from properties
);
select g.full_name
from guests g
inner join bookings b on b.guest_id = g.guest_id
inner join services s on s.booking_id = b.booking_id
where s.service_name = 'Ăn sáng';
select booking_id
from bookings
where datediff(check_out_date, check_in_date) > 3;
select (b.total_price + s.service_fee) as total_price
from bookings b
inner join services s on s.booking_id = b.booking_id;
