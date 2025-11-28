-- Tạo CSDL vầ các bảng
CREATE DATABASE FlightDB;
use FlightDB;
-- tạo bảng
CREATE TABLE Passengers(
passenger_id INT AUTO_INCREMENT PRIMARY KEY,
passenger_name VARCHAR(100) NOT NULL,
email VARCHAR(100) UNIQUE,
phone VARCHAR(15),
nationality VARCHAR(50)

);

CREATE TABLE Flights(
flight_id INT AUTO_INCREMENT PRIMARY KEY,
flight_number VARCHAR(20),
airline VARCHAR(50),
departure_city VARCHAR(50),
arrival_city VARCHAR(50),
ticket_price DECIMAL(15, 2)

);

CREATE TABLE Bookings(
booking_id INT AUTO_INCREMENT PRIMARY KEY,
passenger_id INT, 
flight_id INT, 
booking_date DATE,
seat_number VARCHAR(10)
);
ALTER TABLE Bookings 
ADD FOREIGN KEY Bookings(passenger_id) REFERENCES Passengers(passenger_id);
ALTER TABLE Bookings 
Add  FOREIGN KEY Bookings(flight_id) REFERENCES Flights(flight_id);

-- Thêm dữ liệu
INSERT INTO Passengers(passenger_name,email,phone,nationality)
VALUES 
('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Viet Nam'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'Viet Nam'),
('John Smith', 'john.smith@email.com', '0903333333', 'USA'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Viet Nam'),
('Lee Min Ho', 'lee.minho@email.com', '0905555555', 'Korea'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Viet Nam'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Viet Nam'),
('Michael Jordan', 'michael.j@email.com', '0908888888', 'USA'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Viet Nam'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Viet Nam');

INSERT INTO Flights(flight_number,airline,departure_city,arrival_city,ticket_price)
VALUES 
('VN101', 'Vietnam Airlines', 'Ha Noi', 'TP HCM', 2500000),
('VJ202', 'Vietjet Air', 'Ha Noi', 'Da Nang', 1200000),
('QH303', 'Bamboo Airways', 'TP HCM', 'Phu Quoc', 1800000),
('VN404', 'Vietnam Airlines', 'Da Nang', 'Ha Noi', 2200000),
('VJ505', 'Vietjet Air', 'TP HCM', 'Bangkok', 3000000),
('QH606', 'Bamboo Airways', 'Ha Noi', 'Con Dao', 4500000),
('VN707', 'Vietnam Airlines', 'Can Tho', 'Ha Noi', 2800000),
('VJ808', 'Vietjet Air', 'Hai Phong', 'TP HCM', 1500000),
('QH909', 'Bamboo Airways', 'Ha Noi', 'Nha Trang', 2000000),
('VU001', 'Vietravel Airlines', 'Hue', 'Ha Noi', 1000000);

INSERT INTO Bookings(passenger_id,flight_id,booking_date,seat_number)
VALUES
(1, 1, '2024-02-01', '12A'),
(2, 2, '2024-02-02', '15B'),
(3, 3, '2024-02-03', '01C'),
(4, 4, '2024-02-04', '22D'),
(5, 5, '2024-02-05', '05A'),
(6, 6, '2024-02-06', '10E'),
(7, 7, '2024-02-07', '18F'),
(8, 8, '2024-02-08', '09A'),
(9, 9, '2024-02-09', '11C'),
(10, 10, '2023-12-15', '20D');

-- THAO TÁC DỮ LIỆU:
-- cập nhật dữ liệu:

-- Cập nhật giá vé (ticket_price) của chuyến bay có mã "VN101" thành 3000000.
SET SQL_SAFE_UPDATES = 0;
UPDATE Flights
SET ticket_price = '3000000'
WHERE flight_number = 'VN101';

-- Cập nhật số ghế (seat_number) của vé đặt có booking_id = 1 thành "12B".
UPDATE Bookings
SET seat_number = '12B'
WHERE booking_id = 1;

-- Xóa các vé đặt trong bảng Bookings có ngày đặt (booking_date) trước ngày '2024-01-01'.
DELETE passenger_id
FROM Bookings
WHERE booking_date ='2024-01-01';

-- Xóa chuyến bay có mã (flight_number) là "VU001" khỏi bảng Flights.
DELETE passenger_id
FROM Flights
WHERE flight_number = VU001;

-- TRUY VẤN DỮ LIỆU:
-- truy vấn cơ bản:

-- Lấy ra danh sách các chuyến bay của hãng (airline) là "Vietjet Air".
select *
from Flights
where airline = 'Vietjet Air';

-- Lấy ra danh sách hành khách có quốc tịch (nationality) là "Viet Nam".
select *
from Passengers
where nationality = 'Viet Nam';

-- Lấy ra các chuyến bay có giá vé (ticket_price) lớn hơn 2,000,000.
select * 
from Flights
where ticket_price > ' 2,000,000';

-- Tìm kiếm các hành khách có tên chứa chữ "Nguyen".
select passenger_name
from Passengers
where passenger_name like '%Nguyen%';

-- Lấy ra thông tin của 5 chuyến bay có giá vé cao nhất (Sắp xếp giảm dần).
select *
from Flights
order by ticket_price desc
limit 5;

-- truy vấn nhiều bảng:

-- Lấy ra danh sách gồm: Tên hành khách (passenger_name), Mã chuyến bay (flight_number), Ngày đặt (booking_date) và Số ghế (seat_number).
select  passengers.passenger_name,
flights.flight_number,
bookings.booking_date,
bookings.seat_number
from bookings
 join Passengers on Bookings.passenger_id= Passengers.passenger_id
 join Flights on Bookings.flight_id = Flights.flight_id;

-- Lấy ra tên hành khách và tên hãng hàng không mà họ đã đặt vé.
select passengers.passenger_name,
Flights.airline
from Flights
join passengers;

-- Hiển thị mã chuyến bay và tên hành khách cho các chuyến bay đi đến (arrival_city) là "Ha Noi".
select flights.flight_number,
passengers.passenger_name
from Flights
join passengers
where arrival_city ='Ha Noi';

-- Hiển thị danh sách các chuyến bay của hãng "Vietnam Airlines" và tên hành khách đã đặt vé.
select passengers.passenger_name,
bookings.booking_id,
flight_number
from Flights
join passengers on Bookings.passenger_id = Passengers.passenger_id
join Flights on Bookings.flight_id = Flights.flight_id
where airline = 'Vietnam Airlines';
