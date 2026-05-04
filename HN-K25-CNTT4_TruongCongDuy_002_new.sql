create database manager_movies;
use manager_movies;

create table movies (
	movie_id varchar(5) primary key not null,
    movie_title varchar(150) unique not null,
    movie_genre varchar(50) not null,
    movie_duration int not null ,
    movie_ticket_price decimal(10,2),
    movie_status varchar(20) default 'coming soon',
    movie_release_year int ,
    check (movie_duration > 0)
);

create table customers (
	customer_id varchar(5) primary key not null ,
    customer_name varchar(100) not null,
    customer_email varchar(100) unique,
    customer_phone varchar(15) unique,
    customer_type varchar(50) not null
);

create table bookings (
	booking_id int primary key auto_increment,
    movie_id_fk varchar(5) not null,
    customer_id_fk varchar(5) not null,
    booking_date date,
    booking_seat_number varchar(10) not null
);

create table payments (
	payment_id int auto_increment primary key,
    booking_id_fk int,
    amout decimal(10,2) not null,
    payment_method varchar(50) not null
);

insert into movies values 
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);

insert into customers values
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP') ;

insert into bookings values 
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08') ;

insert into payments values 
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ');

update customers 
set customer_type = 'VIP'
where customer_id = 'C02';

update movies 
set movie_ticket_price = movie_ticket_price * 0.95
where movie_genre = 'Tâm lý';

delete from payments 
where amout < 1000000 ;

update movies 
set movie_status = 'Ended'
where movies_release_year < 2024;

update bookings 
set booking_seat_number = 'S00'
where customer_id_fk = 'C01' and ( booking_date < '2025-12-01' and booking_date >= '2025-11-01');

-- phần 3
-- 1 
select * from movies 
where movie_ticket_price > 80000 and movie_ticket_price < 120000;

-- 2
select customer_name, customer_email from customers
where customer_name like 'Nguyễn%';

-- 3
select movie_title, movie_genre from movies
order by movie_duration desc;
-- 4
select * from movies 
order by movie_release_year desc
limit 3;

-- 5
select * from bookings
where ( booking_date < '2025-12-01' and booking_date >= '2025-11-01');

-- 6
select * from movies 
where movie_title like 'L%' or movie_title like '%i';

-- 7
select * from bookings
where ( booking_date < '2025-12-15' and booking_date >= '2025-11-01');

-- 8
select c.customer_name from bookings b
join customers c on b.customer_id_fk = c.customer_id 
group by c.customer_name
order by c.customer_name;

-- nâng cao vip promax
-- 1 
select c.customer_name from bookings b
join customers c on b.customer_id_fk = c.customer_id 
where customer_type = 'VIP'
group by c.customer_name;
-- 2 
select movie_genre, count(movie_genre) from movies
group by movie_genre;

-- 3 
select c.customer_name,count(c.customer_name) as 'hi hi'  from bookings b
left join customers c on b.customer_id_fk = c.customer_id 
group by c.customer_name;

-- 4
select * from movies 
where movie_id not in (select b.movie_id_fk from bookings b
group by b.movie_id_fk);

-- 5
select c.customer_name, sum(p.amout) as total_pay_ticket from bookings b
join customers c on b.customer_id_fk = c.customer_id 
join payments p on b.booking_id = p.booking_id_fk
group by c.customer_name;

-- 6
select  c.customer_name, count(c.customer_name) 'quantity' from bookings b
join customers c on b.customer_id_fk = c.customer_id 
join movies m on b.movie_id_fk = m.movie_id
group by c.customer_name
having count(distinct m.movie_id) >= 2;

-- 7

select c.customer_name, p.amout from bookings b
join customers c on b.customer_id_fk = c.customer_id 
join payments p on b.booking_id = p.booking_id_fk
where p.amout = (select max(p.amout) from payments p);

-- 8
select m.movie_title, m.movie_genre from bookings b
join movies m on b.movie_id_fk = movie_id
where m.movie_genre = 'hành động';






