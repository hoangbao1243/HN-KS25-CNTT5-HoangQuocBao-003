CREATE DATABASE BookingHotel;
USE BookingHotel;

-- Bảng 1: Guests
CREATE TABLE Guests(
	guest_id VARCHAR(100)  PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE, 
    loyalty_points DECIMAL(10,2) CHECK ( loyalty_points >=0)
);

-- Bảng 2: Guest_Profiles

CREATE TABLE  Guest_Profiles (
	profile_id VARCHAR(100) PRIMARY KEY,
    guest_id VARCHAR(100) ,
	FOREIGN KEY(guest_id) REFERENCES Guests(guest_id),
    address VARCHAR(500) NOT NULL,
    birthday VARCHAR(50) NOT NULL,
    national_id VARCHAR(20) NOT NULL UNIQUE
);

-- Bảng 3: Rooms

CREATE TABLE Rooms(
	room_id VARCHAR(100) PRIMARY KEY,
    room_name VARCHAR(200) NOT NULL, 
    room_type VARCHAR(100) ,
    STATUS ENUM('Standard', 'Deluxe', 'Suite'),
    price_per_night  DECIMAL(10,2) CHECK(price_per_night >0) NOT NULL,
    room_status VARCHAR(100),
    status ENUM('Available', 'Occupied','Maintenance') 
    DEFAULT ('Available')
);

-- Bảng 4: Bookings

CREATE TABLE Bookings(
	booking_id VARCHAR(100) PRIMARY KEY,
    guest_id VARCHAR(100),
    FOREIGN KEY (guests_id) REFERENCES Guests(guest_id),
	check_in_date  DATETIME NOT NULL ,
	check_out_date DATETIME NOT NULL CHECK (check_out_date > check_in_date),
	total_charge  VARCHAR (200) NOT NULL CHECK (total_charge > 0),
    booking_status VARCHAR(100),
    status ENUM('Pending', 'Completed', 'Cancelled')
    DEFAULT ('Available')
);

-- Bảng 5: Room_Log

CREATE TABLE Room_Log(
	log_id VARCHAR(100) PRIMARY KEY,
    FOREIGN KEY (Rooms) REFERENCES Rooms(room_id),
	action_type VARCHAR(100),
    status ENUM  ('Check-in', 'Check-out', 'Maintenance')
    DEFAULT('Available'),
	change_note VARCHAR(500) NOT NULL,
	logged_at DATETIME
);

-- 1. Bảng Khách lưu trú (Guests)

INSERT INTO Guests(guest_id, full_name, email , phone, loyalty_points)
VALUES 
		('1', 'Nguyen Van A', 'anv@gmail.com', '901234567', '150'),
        ('2', 'Tran Thi B', 'btt@gmail.com', '9123456787', '500'),
        ('3', 'Le Van C', 'anv@gmail.com', '922334455', '0'),
        ('4', 'Pham Minh D', 'anv@gmail.com', '933445566', '1000'),
		('4', 'Hoang Anh E', 'ehoang@gmail.com', '944556677', '20');
 
 -- 2. Bảng Hồ sơ chi tiết khách (Guest_Profiles)
 
INSERT INTO Guest_Profiles(profile_id, guest_id, address, birthday, national_id)
VALUES 
		('101', '1', '123 Le Loi, Q1, HCM', '1990/5/15', '12345'),
		('102', '2', '456 Nguyen Hue, Q1, HCM', '1985/10/20', '23456'),
		('103', '3', '789 Phan Chu Trinh, Da Nang', '1995/12/1', '34567'),
        ('104', '4', '101 Hoang Hoa Tham, Ha Noi', '1988/3/25', '45678'),
        ('105', '5', '202 Tran Hung Dao, Can Tho', '2000/7/100', '56789');
       
-- 3. Bảng Phòng khách sạn (Rooms)

INSERT INTO Rooms(room_id, room_name, room_type, price_per_night, room_status)
VALUES 
	('1', 'Room 101', 'Standard', 100000, 'Available'),
    ('2', 'Room 202', 'Deluxe', 100000, 'Occupied'),
    ('3', 'Room 303', 'Suite', 100000, 'Available'),
    ('4', 'Room 404', 'Standard', 100000, 'Occupied'),
    ('5', 'Room 505', 'Deluxe', 100000, 'Maintenance');
    
    -- 4. Bảng Giao dịch đặt phòng (Bookings)
    
INSERT INTO Bookings(booking_id, guest_id, check_in_date, check_out_date, total_charge, booking_status,room_id)
VALUES
		('1001', '2023/11/1 5 10:30', '2023 /11/18 12:00', '300000', 'Completed','1'),
        ('1002', '2023/12/1  14:20', '2023/12/4 12:00', '20000000', 'Completed','2'),
        ('1003', '2021/1/10  9:15', '2021/1/11 12:00', '5000000', 'Pending','2'),
        ('1004', '2023/5/20  16:45', '2023/5/22 12:00', '900000', 'Cancelled','3'),
        ('1005', '2024/1/18 11:00', '2024/1/20 12:00', '8000000', 'Completed','4');

-- 5. Bảng Nhật ký biến động phòng (Room_Log)

INSERT INTO Room_Log(log_id, room_id, action_type, change_note, logged_at)
VALUES 
	('1', '1', 'Check-in', 'Guest checked in', '2023/10/1 8:00'),
    ('2', '1', 'Check-out', 'Guest checked out', '2023/11/15 10:35'),
    ('3', '4', 'Maintenance', 'Room reported as damaged', '2023/11/20 15:00'),
    ('4', '2', 'Check-in', 'New guest arrival', '2023/11/25 9:00'),
	('5', '6', 'Maintenance', 'Schedule maintenance', '2023/12/1 13:00');
    
    
UPDATE Guests 
SET email = '@gmail.com'
WHERE loyalty_points = loyalty_points + 200;

DELETE FROM Rooms_Log
WHERE  logged_at < 10/11/2023