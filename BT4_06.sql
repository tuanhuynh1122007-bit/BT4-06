CREATE DATABASE IF NOT EXISTS QuanLyPhong;
USE QuanLyPhong;


DROP TABLE IF EXISTS Rooms;
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);


DROP TABLE IF EXISTS Bookings;
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    room_id INT
);


INSERT INTO Rooms VALUES (1, 'Phòng Tổng Thống'), (2, 'Phòng Suite'), (3, 'Phòng Deluxe');
INSERT INTO Bookings VALUES (101, 1), (102, NULL); 


SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.room_id = b.room_id 
WHERE 
    b.room_id IS NULL; 