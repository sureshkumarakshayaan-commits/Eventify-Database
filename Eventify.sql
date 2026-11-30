CREATE DATABASE CL_HDCSE_CMU_136_75;
USE CL_HDCSE_CMU_136_75;

--Creating the tables for Eventify
CREATE TABLE Users(user_id VARCHAR(10) PRIMARY KEY NOT NULL, 
username VARCHAR(20) NOT NULL,
email VARCHAR(20) NOT NULL,
password VARCHAR(10) NOT NULL,
role VARCHAR(12) NOT NULL, 
phone VARCHAR(10),
joined_date DATE);

SELECT * FROM Users;

CREATE TABLE Event(event_id VARCHAR(10) PRIMARY KEY NOT NULL,
organizer_id VARCHAR(10) FOREIGN KEY REFERENCES Users(user_id),
title VARCHAR(15) NOT NULL,
venue VARCHAR(20) NOT NULL,
city VARCHAR(20) NOT NULL,
event_date DATE NOT NULL,
category VARCHAR(20) NOT NULL,
total_tickets INT NOT NULL,
available_tickets INT);

SELECT * FROM Event;


CREATE TABLE Booking(booking_id VARCHAR(15) PRIMARY KEY NOT NULL,
cust_id VARCHAR(10) FOREIGN KEY REFERENCES Users(user_id),
event_id VARCHAR(10) FOREIGN KEY REFERENCES Event(event_id),
booking_date DATE NOT NULL,
no_of_tickets INT NOT NULL,
total_amount INT,
payment_method VARCHAR(15) NOT NULL,
b_status VARCHAR (20) NOT NULL,
transaction_id VARCHAR(30));

SELECT * FROM Booking;


CREATE TABLE Ticket(ticket_id VARCHAR(15) PRIMARY KEY NOT NULL,
reference_id VARCHAR(15) FOREIGN KEY REFERENCES Booking(booking_id),
event_id VARCHAR(10) FOREIGN KEY REFERENCES Event(event_id),
seatnumber VARCHAR(20) NOT NULL,
ticket_availability VARCHAR(15) NOT NULL);

SELECT * FROM Ticket;

-- Adding 15 records for each table

INSERT INTO Users
VALUES ('USR001', 'kasun_perera', 'kasun@email.com', 'pass123', 'Customer', '0711234567', '2020-01-15'),
('USR002', 'amali_w', 'amali@email.com', 'pass456', 'Customer', '0722345678', '2023-01-20'),
('USR003', 'lankaevents', 'info@lankaevents.lk', 'orgpass1', 'Organizer', '0111234567', '2019-02-01'),
('USR004', 'nuwan_j', 'nuwan@email.com', 'pass789', 'Customer', '0763456789', '2026-02-10'),
('USR005', 'dilini_f', 'dilini@email.com', 'pass101', 'Customer', '0774567890', '2024-02-15'),
('USR006', 'ceylon_sports', 'sports@lk.com', 'orgpass2', 'Organizer', '0112345678', '2020-03-01'),
('USR007', 'chamath_s', 'chamath@email.com', 'pass112', 'Customer', '0705678901', '2024-03-05'),
('USR008', 'nuwani_r', 'nuwani@email.com', 'pass131', 'Customer', '0716789012', '2025-03-10'),
('USR009', 'colombo_theatre', 'theatre@lk.com', 'orgpass3', 'Organizer', '0113456789', '2022-03-15'),
('USR010', 'isuru_b', 'isuru@email.com', 'pass415', 'Customer', '0727890123', '2026-03-20'),
('USR011', 'tharindu_w', 'tharindu@email.com', 'pass161', 'Customer', '0768901234', '2026-04-01'),
('USR012', 'ruwan_f', 'ruwan@email.com', 'pass718', 'Customer', '0779012345', '2023-04-05'),
('USR013', 'kandy_events', 'kandy@lk.com', 'orgpass4', 'Organizer', '0811234567', '2021-04-10'),
('USR014', 'madhavi_f', 'madhavi@email.com', 'pass192', 'Customer', '0710123456', '2026-04-15'),
('USR015', 'sachith_l', 'sachith@email.com', 'pass202', 'Customer', '0721234567', '2025-04-20');

ALTER TABLE Users
ALTER COLUMN email VARCHAR(50);

SELECT * FROM Users;

INSERT INTO Event
VALUES ('EV001', 'USR003', 'Baila Night', 'Nelum Pokuna', 'Colombo', '2026-06-15', 'Concert', 500, 120),
('EV002', 'USR006', 'SL vs Aus T20', 'Premadasa', 'Colombo', '2026-07-10', 'Sports', 15000, 2500),
('EV003', 'USR009', 'Hamlet Play', 'Lionel Wendt', 'Colombo', '2026-05-20', 'Theater', 300, 45),
('EV004', 'USR003', 'Digital Marketing', 'BMICH', 'Colombo', '2026-06-05', 'Workshop', 200, 80),
('EV005', 'USR013', 'Esala Perahera', 'Kandy City', 'Kandy', '2026-08-15', 'Cultural', 1000, 350),
('EV006', 'USR006', 'Rugby Sevens', 'Sugathadasa', 'Colombo', '2026-09-20', 'Sports', 8000, 1800),
('EV007', 'USR003', 'Yohani Live', 'Hilton', 'Colombo', '2026-06-25', 'Concert', 800, 200),
('EV008', 'USR003', 'Python Workshop', 'Hatch Works', 'Colombo', '2026-05-28', 'Workshop', 100, 30),
('EV009', 'USR009', 'King and I', 'Nelum Pokuna', 'Colombo', '2026-07-05', 'Theater', 600, 180),
('EV010', 'USR013', 'Galle Lit Fest', 'Galle Fort', 'Galle', '2026-10-10', 'Workshop', 500, 250),
('EV011', 'USR003', 'Nuwan Zoysa', 'Bishops College', 'Colombo', '2026-06-08', 'Comedy', 400, 95),
('EV012', 'USR006', 'Ella Marathon', 'Ella Town', 'Ella', '2026-11-01', 'Sports', 2000, 750),
('EV013', 'USR013', 'Traditional Dance', 'Kandyan Arts', 'Kandy', '2026-07-18', 'Cultural', 350, 110),
('EV014', 'USR003', 'AI Workshop', 'Uni Colombo', 'Colombo', '2026-08-22', 'Workshop', 250, 90),
('EV015', 'USR003', 'Christmas Carol', 'St Lucia', 'Colombo', '2026-12-20', 'Concert', 400, 220);

ALTER TABLE Event
ALTER COLUMN title VARCHAR(50);

SELECT * FROM Event;

INSERT INTO Booking
VALUES  ('BKG001', 'USR001', 'EV001', '2026-04-01', 2, 4000, 'Credit Card', 'Confirmed', 'TXN100001'),
('BKG002', 'USR002', 'EV003', '2026-04-02', 4, 8000, 'LankaQR', 'Confirmed', 'TXN100002'),
('BKG003', 'USR004', 'EV005', '2026-04-03', 1, 1500, 'Cash', 'Confirmed', 'TXN100003'),
('BKG004', 'USR005', 'EV002', '2026-04-05', 3, 6000, 'Credit Card', 'Confirmed', 'TXN100004'),
('BKG005', 'USR007', 'EV004', '2026-04-07', 2, 0, '', 'Canceled', 'TXN100005'),
('BKG006', 'USR008', 'EV007', '2026-04-10', 5, 12500, 'Credit Card', 'Confirmed', 'TXN100006'),
('BKG007', 'USR010', 'EV009', '2026-04-12', 1, 2500, 'Debit Card', 'Confirmed', 'TXN100007'),
('BKG008', 'USR011', 'EV006', '2026-04-14', 2, 3000, 'Credit Card', 'Confirmed', 'TXN100008'),
('BKG009', 'USR012', 'EV011', '2026-04-16', 3, 4500, 'LankaQR', 'Confirmed', 'TXN100009'),
('BKG010', 'USR014', 'EV008', '2026-04-18', 1, 0, 'Credit Card', 'Canceled', 'TXN100010'),
('BKG011', 'USR001', 'EV014', '2026-04-20', 2, 5000, 'LankaQR', 'Confirmed', 'TXN100011'),
('BKG012', 'USR002', 'EV012', '2026-04-22', 4, 8000, 'Credit Card', 'Confirmed', 'TXN100012'),
('BKG013', 'USR004', 'EV013', '2026-04-24', 1, 2000, 'LankaQR', 'Confirmed', 'TXN100013'),
('BKG014', 'USR005', 'EV015', '2026-04-26', 2, 6000, 'Credit Card', 'Confirmed', 'TXN100014'),
('BKG015', 'USR007', 'EV010', '2026-04-28', 3, 7500, 'Debit Card', 'Confirmed', 'TXN100015');

SELECT * FROM Booking;

INSERT INTO Ticket
VALUES -- Booking BKG001 (EV001, 2 tickets)
('TKT001', 'BKG001', 'EV001', 'A12', 'Available'),
('TKT002', 'BKG001', 'EV001', 'A13', 'Available'),

-- Booking BKG002 (EV003, 4 tickets)
('TKT003', 'BKG002', 'EV003', 'B05', 'Available'),
('TKT004', 'BKG002', 'EV003', 'B06', 'Available'),
('TKT005', 'BKG002', 'EV003', 'C10', 'Available'),
('TKT006', 'BKG002', 'EV003', 'D02', 'Available'),

-- Booking BKG003 (EV005, 1 ticket)
('TKT007', 'BKG003', 'EV005', 'E07', 'Used'),

-- Booking BKG004 (EV002, 3 tickets)
('TKT008', 'BKG004', 'EV002', 'F03', 'Available'),
('TKT009', 'BKG004', 'EV002', 'F04', 'Available'),
('TKT010', 'BKG004', 'EV002', 'G11', 'Available'),

-- Booking BKG005 (EV004, 2 tickets) - Canceled booking
('TKT011', 'BKG005', 'EV004', 'H01', 'Canceled'),
('TKT012', 'BKG005', 'EV004', 'H02', 'Canceled'),

-- Booking BKG006 (EV007, 5 tickets)
('TKT013', 'BKG006', 'EV007', 'J15', 'Available'),
('TKT014', 'BKG006', 'EV007', 'J16', 'Available'),
('TKT015', 'BKG006', 'EV007', 'K08', 'Available'),
('TKT016', 'BKG006', 'EV007', 'K09', 'Available'),
('TKT017', 'BKG006', 'EV007', 'K10', 'Available'),

-- Booking BKG007 (EV009, 1 ticket)
('TKT018', 'BKG007', 'EV009', 'L01', 'Available'),

-- Booking BKG008 (EV006, 2 tickets)
('TKT019', 'BKG008', 'EV006', 'M12', 'Available'),
('TKT020', 'BKG008', 'EV006', 'M13', 'Available'),

-- Booking BKG009 (EV011, 3 tickets)
('TKT021', 'BKG009', 'EV011', 'N05', 'Available'),
('TKT022', 'BKG009', 'EV011', 'N06', 'Available'),
('TKT023', 'BKG009', 'EV011', 'N07', 'Available'),

-- Booking BKG010 (EV008, 1 ticket) - Canceled booking
('TKT024', 'BKG010', 'EV008', 'P01', 'Canceled'),

-- Booking BKG011 (EV014, 2 tickets)
('TKT025', 'BKG011', 'EV014', 'Q10', 'Available'),
('TKT026', 'BKG011', 'EV014', 'Q11', 'Available'),

-- Booking BKG012 (EV012, 4 tickets)
('TKT027', 'BKG012', 'EV012', 'R02', 'Available'),
('TKT028', 'BKG012', 'EV012', 'R03', 'Available'),
('TKT029', 'BKG012', 'EV012', 'R04', 'Available'),
('TKT030', 'BKG012', 'EV012', 'R05', 'Available'),

-- Booking BKG013 (EV013, 1 ticket)
('TKT031', 'BKG013', 'EV013', 'S20', 'Available'),

-- Booking BKG014 (EV015, 2 tickets)
('TKT032', 'BKG014', 'EV015', 'T07', 'Available'),
('TKT033', 'BKG014', 'EV015', 'T08', 'Available'),

-- Booking BKG015 (EV010, 3 tickets)
('TKT034', 'BKG015', 'EV010', 'U15', 'Available'),
('TKT035', 'BKG015', 'EV010', 'U16', 'Available'),
('TKT036', 'BKG015', 'EV010', 'U17', 'Available');


SELECT * FROM Ticket;

-- Task 05 Writing relevant queries to derive output


--Task 5.1 Listing all upcoming events after today
SELECT * FROM Event
WHERE event_date > '2026-04-13'
ORDER BY event_date;



--Task 5.2 Finding all events happening at 'National Stadium'
SELECT * FROM EVENT
WHERE venue = 'National Stadium';




--Task 5.3 Showing all bookings with usernames and event names
SELECT Booking.booking_id, Booking.b_status,Booking.booking_date, Booking.no_of_tickets,
Booking.payment_method, Booking.total_amount, Users.username, Event.title AS event_name FROM Booking
INNER JOIN Users
ON Users.user_id = Booking.cust_id
INNER JOIN Event
ON Event.event_id = Booking.event_id;




--5.4 Calculating total revenue for each event
SELECT Event.event_id, Event.title AS event_name, SUM(Booking.total_amount) AS total_revenue
FROM Event
LEFT JOIN Booking
ON Booking.event_id = Event.event_id 
AND 
Booking.b_status = 'Confirmed'
GROUP BY Event.event_id, Event.title
--ADDING ORDER BY FUNCTION FOR BETTER VIEWING
ORDER BY total_revenue;





--5.5 Finding the top 5 most popular events by number of tickets sold
SELECT Event.event_id, Event.title, SUM(Booking.no_of_tickets) AS tickets_sold
FROM Event
INNER JOIN Booking
ON Booking.event_id = Event.event_id
WHERE Booking.b_status = 'Confirmed'
GROUP BY Event.event_id, Event.title
ORDER BY tickets_sold DESC;
