create database DGNL2;

use DGNL2;

create table Movies(
	movie_id varchar(5) primary key,
    title varchar(150) not null unique,
    genre varchar(50) not null,
    duration int not null,
    ticket_price decimal(10,2) not null,
    status varchar(20) check(status in('Showing','Coming Soon','Ended')) not null
);

create table Customers(
	customer_id varchar(5) primary key,
    full_name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(15) not null,
    customer_type ENUM('Standard', 'VIP', 'Student')
);

create table Bookings(
	booking_id int primary key auto_increment,
    booking_date date not null,
    seat_number varchar(10),
    movie_id varchar(5) not null,
	customer_id varchar(5) not null,
    foreign key (movie_id) references Movies (movie_id),
    foreign key (customer_id) references Customers (customer_id)
);

create table Payments(
	payment_id int primary key auto_increment,
    booking_id int not null,
    amount decimal(10,2) not null,
    payment_method varchar(50) not null,
    foreign key (booking_id) references Bookings(booking_id)
);

alter table Movies
modify duration int check (duration >0);

alter table Movies
modify status varchar(20) 
check(status in ('Showing','Coming Soon','Ended')) 
default 'Coming Soon';

alter table Movies
add release_year int;

-- them du lieu vao bang

insert into Movies(movie_id, title,genre,duration,ticket_price,status,release_year)
values
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);

insert into Customers 
values
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

insert into Bookings(booking_id,movie_id,customer_id,booking_date,seat_number)
values
('1','V01', 'C01', '2025-11-10', 'A12'),
('2','V03', 'C03', '2025-11-12', 'B05'),
('3','V05', 'C05', '2025-11-15', 'F01'),
('4','V01', 'C02', '2025-12-01', 'A13'),
('5','V03', 'C01', '2025-12-05', 'C10'),
('6','V05', 'C04', '2025-12-10', 'G08');

insert into Payments
values
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ');

update Customers
set customer_type = 'VIP' where customer_id = 'C02';

update Movies
set ticket_price = ticket_price *0.95 
where genre = 'Tâm lý';

delete from Payments
where amount < 100000;

update Movies
set status = 'Ended'
where release_year <=2024;

update Bookings
set seat_number = 'S00' 
where customer_id = 'C01';

-- truy van du lieu
-- cau 1 Liệt kê phim có giá vé từ 80,000 đến 120,000.
select *
from Movies
where ticket_price >= 80000 and ticket_price <=120000;

-- cau 2 Lấy full_name, email của khách hàng họ 'Nguyễn'
select 
	full_name,
    email
from Customers
where full_name like '%Nguyễn%';

-- cau 3 Hiển thị title, genre, sắp xếp theo duration giảm dần
select 
	title,
    genre
from Movies
order by duration desc;

-- cau 4 Lấy ra 3 bộ phim mới nhất (theo release_year)
select *
from Movies
order by release_year desc
limit 3;

-- cau 5 Hiển thị đơn đặt vé diễn ra trong tháng 11/2025
select *
from Bookings
where booking_date >= '2025-11-01' and booking_date <= '2025-11-30';

-- cau 6 Tìm phim có tên bắt đầu bằng 'L' hoặc kết thúc bằng 'i'.
select *
from Movies
where title like 'L%' or title like '%i';

-- cau 7 Lấy đơn đặt vé từ ngày '2025-11-01' đến '2025-12-15'
select * 
from Bookings
where booking_date >= '2025-11-01' and booking_date < '2025-12-15';

-- cau 8 Sắp xếp danh sách khách hàng theo tên (A-Z)
select *
from Customers
order by full_name asc;

-- truy van du lieu nang cao
-- cau 1 Hiển thị thông tin đặt vé của khách hàng loại 'VIP'.

-- cau 2 Thống kê mỗi thể loại có bao nhiêu bộ phim
select 
	genre,
    count(title)
from Movies
group by genre;

-- cau 3 Liệt kê khách hàng và tổng số lần đặt vé (hiển thị cả người chưa đặt)
select 
    c.customer_id,
    c.full_name,
    count(b.booking_id) as total_bookings
from Customers c
left join Bookings b on c.customer_id = b.customer_id
group by c.customer_id, c.full_name;

-- cau 4 Tìm các bộ phim chưa từng được đặt vé.
select m.*
from Movies m
left join Bookings b on m.movie_id = b.movie_id
where b.movie_id is null;

-- cau 5 Tính tổng số tiền mỗi khách đã thanh toán.
-- cau 6 Hiển thị tên khách đã đặt trên 2 bộ phim khác nhau
-- cau 7 Tìm khách đã đặt phim có giá vé cao nhất
select distinct
	c.*
from Customers c
join Bookings b on c.customer_id = b.customer_id
join Movies m on b.movie_id = m.movie_id
where m.ticket_price = (
    select max(ticket_price) from Movies
);
-- cau 8 Liệt kê phim 'Hành động' đã được đặt vé ít nhất 1 lần
select distinct m.*
from Movies m
join Bookings b on m.movie_id = b.movie_id
where m.genre = 'Hành động';

