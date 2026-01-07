create database thuchanhss8;
use thuchanhss8;

DROP TABLE IF EXISTS bookings;DROP TABLE IF EXISTS rooms;DROP TABLE IF EXISTS guests;
CREATE TABLE guests (    guest_id INT PRIMARY KEY AUTO_INCREMENT,    guest_name VARCHAR(100),    phone VARCHAR(20));
CREATE TABLE rooms (    room_id INT PRIMARY KEY AUTO_INCREMENT,    room_type VARCHAR(50),    price_per_day DECIMAL(10,0));
CREATE TABLE bookings (    booking_id INT PRIMARY KEY AUTO_INCREMENT,    guest_id INT,    room_id INT,    check_in DATE,    check_out DATE,    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),    FOREIGN KEY (room_id) REFERENCES rooms(room_id));
INSERT INTO guests (guest_name, phone) VALUES('Nguyễn Văn An', '0901111111'),('Trần Thị Bình', '0902222222'),('Lê Văn Cường', '0903333333'),('Phạm Thị Dung', '0904444444'),('Hoàng Văn Em', '0905555555');
INSERT INTO rooms (room_type, price_per_day) VALUES('Standard', 500000),('Standard', 500000),('Deluxe', 800000),('Deluxe', 800000),('VIP', 1500000),('VIP', 2000000);
INSERT INTO bookings (guest_id, room_id, check_in, check_out) VALUES(1, 1, '2024-01-10', '2024-01-12'), (1, 3, '2024-03-05', '2024-03-10'), (2, 2, '2024-02-01', '2024-02-03'), (2, 5, '2024-04-15', '2024-04-18'), (3, 4, '2023-12-20', '2023-12-25'),(3, 6, '2024-05-01', '2024-05-06'), (4, 1, '2024-06-10', '2024-06-11'); 

-- Liệt kê tên khách và số điện thoại của tất cả khách hàng
select guest_name, phone from guests;
-- Liệt kê các loại phòng khác nhau trong khách sạn
select room_type from rooms;
-- Hiển thị loại phòng và giá thuê theo ngày, sắp xếp theo giá tăng dần
select room_type, price_per_day from rooms
order by price_per_day;
-- Hiển thị các phòng có giá thuê lớn hơn 1.000.000
select room_type from rooms
where price_per_day > 1000000;
-- 	Liệt kê các lần đặt phòng diễn ra trong năm 2024
select * from bookings
where check_in between '2024-01-01 ' and '2024-12-31';
-- Cho biết số lượng phòng của từng loại phòng
select room_type,count(*) as 'Tong so phong'
from rooms
group by room_type;
-- Hãy liệt kê danh sách các lần đặt phòng
select g.guest_name as 'Ten khach hang',r.room_type as booked_room_type,b.check_in
from bookings b
join guests g on b.guest_id = g.guest_id
join rooms r on b.room_id = r.room_id
order by b.check_in;
-- Cho biết mỗi khách đã đặt phòng bao nhiêu lần
select g.guest_name,count(b.booking_id) as 'So lan dat phong'
from guests g
left join bookings b on g.guest_id = b.guest_id
group by g.guest_id, g.guest_name;
-- Tính doanh thu của mỗi phòng
select r.room_id,r.room_type,sum(datediff(b.check_out, b.check_in) * r.price_per_day) as 'Tong doanh thu'
from rooms r
join bookings b on r.room_id = b.room_id
group by r.room_id, r.room_type, r.price_per_day;
-- Hiển thị tổng doanh thu của từng loại phòng
select r.room_type,sum(datediff(b.check_out, b.check_in) * r.price_per_day) as 'Tong doanh thu'
from rooms r
join bookings b on r.room_id = b.room_id
group by r.room_type;
-- Tìm những khách đã đặt phòng từ 2 lần trở lên
select g.guest_id,g.guest_name,count(b.booking_id) as 'So lan dat phong'
from guests g
join bookings b on g.guest_id = b.guest_id
group by g.guest_id, g.guest_name
having count(b.booking_id) >= 2;
-- Tìm loại phòng có số lượt đặt phòng nhiều nhất
select r.room_type,count(b.booking_id) as 'So lan dat'
from rooms r
join bookings b on r.room_id = b.room_id
group by r.room_type
order by 'So lan dat' desc
limit 1;
-- Hiển thị những khách chưa từng đặt phòng
select guest_name from guests
where guest_id not in (select guest_id from bookings);

