CREATE DATABASE lession_5;
USE lession_5;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    status VARCHAR(20)
);

INSERT INTO Rooms (room_id, room_name) VALUES
(1,'Phòng VIP'),
(2,'Phòng Deluxe'),
(3,'Phòng Standard'),
(4,'Phòng Suite'),
(5,'Phòng Family');

INSERT INTO Bookings (room_id, status) VALUES
(1,'COMPLETED'),
(1,'CANCELLED'),
(2,'COMPLETED'),
(2,'FAILED'),
(3,'COMPLETED');
/*
Chỉ cần 1 giá trị NULL trong subquery
Toàn bộ điều kiện NOT IN trở thành UNKNOWN
Query trả về 0 dòng
*/
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;