CREATE DATABASE hackathon;
USE hackathon;
CREATE TABLE Movies (
	movie_id varchar(5) primary key not null,
    movie_name varchar(100) not null,
    genre varchar(255) not null,
    duration varchar(255) check(duration > 0),
    age_rating varchar(5)
);
CREATE TABLE Rooms (
	room_id varchar(5) primary key not null,
    room_name varchar(100) not null,
    seat_cout varchar(100) not null,
    room_type varchar(10),
    room_status bit default(1)
);
CREATE TABLE Showtimes (
	show_id varchar(5) primary key not null,
    movie_id varchar(5),
    room_id varchar(5),
    foreign key(movie_id) references Movies(movie_id),
    foreign key(room_id) references Rooms(room_id),
    start_time datetime default(current_timestamp()),
    end_time datetime default(current_timestamp()),
    show_status varchar(255)
); 
CREATE TABLE Bookings(
	booking_id varchar(5) primary key not null,
    show_id varchar(5),
    foreign key(show_id) references Showtimes(show_id),
    seat_no varchar(5) not null,
    hold_time datetime default(current_timestamp()),
    payment_status enum('Paid','Pending','Expired')
);
INSERT INTO Movies
VALUES 
('PH001','Avengers:Secret Wars','Action',180,13),
('PH002','Doraemon Movie','Animation',105,'P'),
('PH003','The Nun','Horror',120,18),
('PH004','Instertellar','Sci-fi',169,13),
('PH005','Kungfu Panda 4','Animation',94,'P');
INSERT INTO Rooms
Values 
('PC001','Hall A',120,'IMAX',1),
('PC002','Hall B',80,'3D',1),
('PC003','Hall C',60,'2D',0),
('PC004','Hall D',100,'3D',1),
('PC005','Hall E',150,'IMAX',1);
INSERT INTO Showtimes 
VALUES 
('SC001','PH001','PC001','2026-05-20 18:00','2026-05-20 21:00','Scheduled'),
('SC002','PH002','PC002','2026-05-20 14:00','2026-05-20 15:45','Scheduled'),
('SC003','PH003','PC003','2026-05-20 20:00','2026-05-20 22:00','Cancelled'),
('SC004','PH004','PC004','2026-05-21 19:20','2026-05-21 21:49','Scheduled'),
('SC005','PH005','PC002','2026-05-21 09:20','2026-05-21 10:34','Scheduled'),
('SC006','PH001','PC001','2026-05-21 14:20','2026-05-21 17:00','Scheduled');
INSERT INTO Bookings 
VALUES
('BK001','SC001','A12','2026-05-20 17:45','Paid'),
('BK002','SC001','A13','2026-05-20 17:46','Pending'),
('BK003','SC001','A14','2026-05-20 17:40','Expired'),
('BK004','SC001','B01','2026-05-20 17:42','Expired'),
('BK005','SC001','B02','2026-05-20 17:43','Expired'),
('BK006','SC002','B05','2026-05-20 13:55','Paid'),
('BK007','SC004','C20','2026-05-21 18:50','Paid'),
('BK008','SC005','D09','2026-05-21 08:55','Pending'),
('BK009','SC006','E01','2026-05-21 13:30','Paid'),
('BK010','SC006','E02','2026-05-21 13:35','Paid');
UPDATE Showtimes
SET show_status = 'Suspended'
WHERE room_id = 'PC003';
-- Khong the xoa phim the nun dang o bang cha va co 1 bang dang tham chieu den nen se khong the xoa duoc 
DELETE FROM Movies
WHERE movie_id = 'PH003'
AND (
	SELECT movie_id 
    FROM Showtimes
    WHERE movie_id is not null
);
SELECT b.show_id, b.movie_id, b.room_id, b.start_time, b.end_time
FROM Showtimes b
ORDER BY show_id
LIMIT 2 OFFSET 5