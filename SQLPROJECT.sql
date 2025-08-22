CREATE DATABASE MINI;
USE MINI;

-- drop  database mini;

-- 1. Hotels
CREATE TABLE Hotels (
    H_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    rating DECIMAL(2,1) CHECK (rating >= 0 AND rating <= 5)
);

-- 2. Room_Types
CREATE TABLE Room_Types (
    RT_id INT PRIMARY KEY AUTO_INCREMENT,
    RT_name VARCHAR(50) NOT NULL,
    description VARCHAR(200)
);

-- 3. Rooms
CREATE TABLE Rooms (
    R_id INT PRIMARY KEY AUTO_INCREMENT,
    H_id INT NOT NULL,
    RT_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    status VARCHAR(20) DEFAULT 'Available',
    FOREIGN KEY (H_id) REFERENCES Hotels(H_id),
    FOREIGN KEY (RT_id) REFERENCES Room_Types(RT_id)
);

-- 4. Guests
CREATE TABLE Guests (
    G_id INT PRIMARY KEY AUTO_INCREMENT,
    fname VARCHAR(50) NOT NULL,
    lname VARCHAR(50) NOT NULL,
    ph VARCHAR(15),
    email VARCHAR(100) UNIQUE
);

-- 5. Employees
CREATE TABLE Employees (
    E_id INT PRIMARY KEY AUTO_INCREMENT,
    H_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    job VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary >= 0),
    FOREIGN KEY (H_id) REFERENCES Hotels(H_id)
);

-- 6. Bookings
CREATE TABLE Bookings (
    B_id INT PRIMARY KEY AUTO_INCREMENT,
    G_id INT NOT NULL,
    R_id INT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Confirmed',
    FOREIGN KEY (G_id) REFERENCES Guests(G_id),
    FOREIGN KEY (R_id) REFERENCES Rooms(R_id)
);

-- 7. Payments
CREATE TABLE Payments (
    P_id INT PRIMARY KEY AUTO_INCREMENT,
    B_id INT NOT NULL,
    paid BOOLEAN DEFAULT 0,
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    method VARCHAR(20),
    status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (B_id) REFERENCES Bookings(B_id)
);

-- 8. Services
CREATE TABLE Services (
    S_id INT PRIMARY KEY AUTO_INCREMENT,
    S_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0)
);

-- 9. Booking_Services
CREATE TABLE Booking_Services (
    BS_id INT PRIMARY KEY AUTO_INCREMENT,
    B_id INT NOT NULL,
    S_id INT NOT NULL,
    quantity INT DEFAULT 1 CHECK (quantity > 0),
    FOREIGN KEY (B_id) REFERENCES Bookings(B_id),
    FOREIGN KEY (S_id) REFERENCES Services(S_id)
);

-- 10. Amenities
CREATE TABLE Amenities (
    A_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(200)
);

-- 11. Room_Amenities
CREATE TABLE Room_Amenities (
    RA_id INT PRIMARY KEY AUTO_INCREMENT,
    R_id INT NOT NULL,
    A_id INT NOT NULL,
    FOREIGN KEY (R_id) REFERENCES Rooms(R_id),
    FOREIGN KEY (A_id) REFERENCES Amenities(A_id)
);

-- 12. Reviews
CREATE TABLE Reviews (
    FB_id INT PRIMARY KEY AUTO_INCREMENT,
    G_id INT NOT NULL,
    H_id INT NOT NULL,
    rating DECIMAL(2,1) CHECK (rating >= 0 AND rating <= 5),
    date DATE,
    comment TEXT,
    FOREIGN KEY (G_id) REFERENCES Guests(G_id),
    FOREIGN KEY (H_id) REFERENCES Hotels(H_id)
);

-- Test table for manipulation

-- INSERTING VALUES FOR ALL THE 12 TABLES

INSERT INTO Hotels (name, location, rating) VALUES
('Grand Palace', 'Mumbai', 4.5),
('Sea View Resort', 'Goa', 4.2),
('Mountain Retreat', 'Manali', 4.7),
('City Lights Hotel', 'Delhi', 4.0),
('Royal Heritage', 'Jaipur', 4.6),
('Lakeside Inn', 'Udaipur', 4.4),
('Skyline Tower', 'Bengaluru', 4.3),
('Sunset Boulevard', 'Chennai', 4.1),
('Green Valley Resort', 'Munnar', 4.8),
('Desert Mirage', 'Jaisalmer', 4.3),
('Palm Breeze', 'Pondicherry', 4.5),
('Pearl View', 'Kochi', 4.6),
('Silver Sands', 'Goa', 4.4),
('Blue Horizon', 'Visakhapatnam', 4.2),
('Golden Gate', 'Kolkata', 4.0),
('Hilltop Resort', 'Shimla', 4.5),
('Twin Towers Hotel', 'Hyderabad', 4.3),
('Majestic Stay', 'Bhopal', 4.1),
('Lotus Bloom Hotel', 'Lucknow', 4.4),
('Royal Orchid', 'Ahmedabad', 4.2);

INSERT INTO Room_Types (RT_name, description) VALUES
('Single', 'Single bed with basic amenities'),
('Double', 'Double bed, ideal for couples'),
('Deluxe', 'Spacious room with premium facilities'),
('Suite', 'Luxury suite with living area'),
('Family', 'Large room for families'),
('Penthouse', 'Top floor luxury experience'),
('Business', 'Work desk, high-speed internet'),
('Budget', 'Affordable room with basic facilities'),
('Sea View', 'Overlooks the sea'),
('Mountain View', 'Overlooks the mountains'),
('Garden View', 'Overlooks hotel gardens'),
('Executive', 'Premium room for business travellers'),
('Standard', 'Standard facilities and comfort'),
('Presidential Suite', 'Highest luxury and comfort level'),
('Villa', 'Detached villa with private entrance');

INSERT INTO Amenities (name, description) VALUES
('Wi-Fi', 'High-speed internet access'),
('Air Conditioning', 'Room temperature control'),
('Mini-bar', 'Small fridge with drinks'),
('Smart TV', 'HD television with streaming'),
('Room Heater', 'For cold weather comfort'),
('Balcony', 'Private balcony space'),
('Coffee Maker', 'In-room coffee/tea machine'),
('Bathtub', 'Premium bathroom with bathtub'),
('Hair Dryer', 'Electric hair dryer'),
('Safe', 'Secure vault for valuables'),
('Iron', 'Iron and ironing board'),
('Jacuzzi', 'Private jacuzzi tub'),
('Kitchenette', 'Small kitchen area'),
('Soundproofing', 'Noise-proof room walls'),
('Complimentary Breakfast', 'Free breakfast for guests');

INSERT INTO Services (S_name, price) VALUES
('Airport Pickup', 1500.00),
('Laundry Service', 500.00),
('Room Service', 300.00),
('Spa Treatment', 2000.00),
('City Tour', 2500.00),
('Car Rental', 3500.00),
('Breakfast in Bed', 400.00),
('Pet Care', 800.00),
('Gym Access', 300.00),
('Swimming Pool Access', 500.00),
('Yoga Session', 600.00),
('Cooking Class', 1200.00),
('Business Centre Access', 700.00),
('Conference Room Booking', 1500.00),
('Event Management', 5000.00),
('Live Music Night', 1000.00),
('Snorkelling Trip', 3500.00),
('Hiking Guide', 2500.00),
('Photography Service', 2000.00),
('Massage Therapy', 1800.00);

INSERT INTO Guests (fname, lname, ph, email) VALUES
('Arjun', 'Mehta', '9876543210', 'arjun.mehta@mail.com'),
('Priya', 'Kapoor', '9876543211', 'priya.kapoor@mail.com'),
('Ravi', 'Sharma', '9876543212', 'ravi.sharma@mail.com'),
('Sneha', 'Nair', '9876543213', 'sneha.nair@mail.com'),
('Karan', 'Patel', '9876543214', 'karan.patel@mail.com'),
('Neha', 'Jain', '9876543215', 'neha.jain@mail.com'),
('Amit', 'Verma', '9876543216', 'amit.verma@mail.com'),
('Pooja', 'Reddy', '9876543217', 'pooja.reddy@mail.com'),
('Vivek', 'Iyer', '9876543218', 'vivek.iyer@mail.com'),
('Ritu', 'Malhotra', '9876543219', 'ritu.malhotra@mail.com'),
('Deepak', 'Joshi', '9876543220', 'deepak.joshi@mail.com'),
('Shreya', 'Menon', '9876543221', 'shreya.menon@mail.com'),
('Manish', 'Agarwal', '9876543222', 'manish.agarwal@mail.com'),
('Anita', 'Bose', '9876543223', 'anita.bose@mail.com'),
('Vikas', 'Rao', '9876543224', 'vikas.rao@mail.com'),
('Divya', 'Singh', '9876543225', 'divya.singh@mail.com'),
('Rajesh', 'Kumar', '9876543226', 'rajesh.kumar@mail.com'),
('Meera', 'Pillai', '9876543227', 'meera.pillai@mail.com'),
('Harish', 'Gupta', '9876543228', 'harish.gupta@mail.com'),
('Anjali', 'Desai', '9876543229', 'anjali.desai@mail.com');

INSERT INTO Rooms (H_id, RT_id, price, status) VALUES
(1, 3, 3500.00, 'Available'),
(1, 4, 5000.00, 'Occupied'),
(2, 1, 2000.00, 'Available'),
(2, 5, 4200.00, 'Under Maintenance'),
(3, 2, 2800.00, 'Available'),
(3, 6, 8000.00, 'Available'),
(4, 7, 5500.00, 'Occupied'),
(4, 1, 2100.00, 'Available'),
(5, 3, 3700.00, 'Available'),
(5, 12, 6000.00, 'Available'),
(6, 8, 2500.00, 'Available'),
(6, 15, 12000.00, 'Occupied'),
(7, 10, 4000.00, 'Available'),
(7, 5, 4500.00, 'Available'),
(8, 14, 15000.00, 'Available'),
(8, 2, 2900.00, 'Occupied'),
(9, 11, 3800.00, 'Available'),
(9, 1, 2000.00, 'Available'),
(10, 4, 5000.00, 'Available'),
(10, 13, 6500.00, 'Available');

INSERT INTO Employees (H_id, name, job, salary) VALUES
(1, 'Ramesh Kumar', 'Manager', 55000.00),
(1, 'Sita Verma', 'Receptionist', 25000.00),
(2, 'Anil Sharma', 'Chef', 40000.00),
(2, 'Preeti Mehta', 'Housekeeping', 22000.00),
(3, 'Vivek Rao', 'Security', 18000.00),
(3, 'Varsha Kapoor', 'Manager', 56000.00),
(4, 'Rohit Nair', 'Chef', 41000.00),
(4, 'Meena Sharma', 'Receptionist', 26000.00),
(5, 'Ajay Malhotra', 'Manager', 53000.00),
(5, 'Kavita Singh', 'Housekeeping', 23000.00);

INSERT INTO Room_Amenities (R_id, A_id) VALUES
(1, 1),  -- Room 1 has Wi-Fi
(1, 2),  -- Room 1 has Air Conditioning
(2, 3),  -- Room 2 has Mini-bar
(3, 4),  -- Room 3 has Smart TV
(4, 5),
(5, 6),
(6, 7),
(7, 8),
(8, 9),
(9, 10);

INSERT INTO Bookings (G_id, R_id, check_in, check_out, status) VALUES
(1, 5, '2025-08-01', '2025-08-05', 'Confirmed'),
(2, 10, '2025-08-02', '2025-08-04', 'Checked Out'),
(3, 15, '2025-08-03', '2025-08-06', 'Cancelled'),
(4, 8, '2025-08-05', '2025-08-08', 'Confirmed'),
(5, 20, '2025-08-06', '2025-08-10', 'Confirmed'),
(6, 12, '2025-08-07', '2025-08-11', 'Checked Out'),
(7, 3, '2025-08-08', '2025-08-09', 'Confirmed'),
(8, 25, '2025-08-09', '2025-08-12', 'Confirmed'),
(9, 30, '2025-08-10', '2025-08-14', 'Cancelled'),
(10, 7, '2025-08-11', '2025-08-15', 'Confirmed'),
(11, 2, '2025-08-12', '2025-08-14', 'Checked Out'),
(12, 40, '2025-08-13', '2025-08-18', 'Confirmed'),
(13, 50, '2025-08-14', '2025-08-17', 'Confirmed'),
(14, 60, '2025-08-15', '2025-08-19', 'Confirmed'),
(15, 18, '2025-08-16', '2025-08-20', 'Cancelled'),
(16, 28, '2025-08-17', '2025-08-21', 'Confirmed'),
(17, 65, '2025-08-18', '2025-08-22', 'Confirmed'),
(18, 33, '2025-08-19', '2025-08-23', 'Checked Out'),
(19, 13, '2025-08-20', '2025-08-25', 'Confirmed'),
(20, 9, '2025-08-21', '2025-08-24', 'Confirmed');

INSERT INTO Payments (B_id, paid, amount, method, status) VALUES
(1, TRUE, 3500.00, 'Card', 'Completed'),
(1, TRUE, 1500.00, 'UPI', 'Completed'), -- partial second payment
(2, TRUE, 4200.00, 'Cash', 'Completed'),
(3, FALSE, 2800.00, 'Card', 'Pending'),
(4, TRUE, 5000.00, 'UPI', 'Completed'),
(5, TRUE, 4500.00, 'Card', 'Completed'),
(6, TRUE, 3000.00, 'Net Banking', 'Completed'),
(7, TRUE, 2200.00, 'UPI', 'Completed'),
(8, TRUE, 4000.00, 'Card', 'Completed'),
(9, FALSE, 2500.00, 'UPI', 'Pending'),
(10, TRUE, 6000.00, 'Cash', 'Completed'),
(11, TRUE, 3500.00, 'Card', 'Completed'),
(12, TRUE, 5000.00, 'UPI', 'Completed');

INSERT INTO Booking_Services (B_id, S_id, quantity) VALUES
(1, 3, 2),  -- Room service twice
(2, 1, 1),  -- Airport pickup
(4, 4, 1),  -- Spa treatment
(5, 2, 3),  -- Laundry service 3 times
(6, 6, 1),  -- Car rental
(8, 7, 2),  -- Breakfast in bed twice
(10, 5, 1), -- City tour
(12, 8, 1), -- Pet care
(14, 9, 4), -- Gym access
(16, 11, 1); -- Yoga session

INSERT INTO Reviews (G_id, H_id, rating, date, comment) VALUES
(1, 1, 4.5, '2025-08-06', 'Great service and clean rooms.'),
(2, 2, 4.0, '2025-08-07', 'Nice view, but food could improve.'),
(3, 3, 5.0, '2025-08-08', 'Best hotel experience ever!'),
(4, 4, 4.2, '2025-08-09', 'Friendly staff and good location.'),
(5, 5, 3.8, '2025-08-10', 'Decent stay, a bit noisy.'),
(6, 6, 4.6, '2025-08-11', 'Lovely lake view and clean rooms.'),
(7, 7, 4.4, '2025-08-12', 'Comfortable and well-priced.'),
(8, 8, 4.3, '2025-08-13', 'Fast check-in and cozy rooms.'),
(9, 9, 4.9, '2025-08-14', 'Beautiful resort, worth every penny.'),
(10, 10, 3.5, '2025-08-15', 'Good service but long wait at breakfast.'),
(11, 11, 4.7, '2025-08-16', 'Highly recommended!'),
(12, 12, 4.1, '2025-08-17', 'Nice amenities and peaceful environment.'); 


-- ---------------------------------------------------------------------------

/* ================================
   PART 1: Manipulation on Test_Table
================================ */

/* 1. Create Test_Table with ID, name, location, score */
CREATE TABLE IF NOT EXISTS Test_Table (
    test_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    score DECIMAL(3,1)
);

/* 2. Insert sample rows into Test_Table */
INSERT INTO Test_Table (name, location, score) VALUES
('Alpha', 'Mumbai', 4.5),
('Bravo', 'Delhi', 3.8),
('Charlie', 'Goa', 4.2),
('Delta', 'Chennai', 3.9);

/* 3. Update a record's score in Test_Table */
UPDATE Test_Table SET score = 4.9 WHERE name = 'Charlie';

/* 4. Alter Test_Table: Add column 'remarks' */
ALTER TABLE Test_Table ADD COLUMN remarks VARCHAR(100);

/* 5. Alter Test_Table: Modify 'location' column to VARCHAR(100) */
ALTER TABLE Test_Table MODIFY location VARCHAR(100);

/* 6. Alter Test_Table: Drop 'remarks' column */
ALTER TABLE Test_Table DROP COLUMN remarks;

/* 7. Delete record where name='Delta' */
DELETE FROM Test_Table WHERE name = 'Delta';

/* 8. Truncate Test_Table: Delete all rows but keep structure */
TRUNCATE TABLE Test_Table;

/* 9. Drop Test_Table completely */
DROP TABLE IF EXISTS Test_Table;


/* ==============================================
   PART 2: Read-Only Queries on Hotel Booking System
============================================== */

/* 10. Select all hotels */
SELECT * FROM Hotels;

/* 11. Select rooms with price > 5000 */
SELECT * FROM Rooms WHERE price > 5000;

/* 12. List guests ordered by first name */
SELECT fname, lname FROM Guests ORDER BY fname ASC;

/* 13. List distinct hotel locations */
SELECT DISTINCT location FROM Hotels;

/* 14. Count total bookings */
SELECT COUNT(*) AS total_bookings FROM Bookings;

/* 15. Average room price per hotel */
SELECT H_id, AVG(price) AS avg_price FROM Rooms GROUP BY H_id;

/* 16. Hotels with more than 5 rooms */
SELECT H_id, COUNT(*) AS room_count FROM Rooms GROUP BY H_id HAVING room_count > 5;

/* 17. Guest name and booked room price (inner join) */
SELECT G.fname, G.lname, R.price
FROM Bookings B
JOIN Guests G ON B.G_id = G.G_id
JOIN Rooms R ON B.R_id = R.R_id;

/* 18. Hotels with reviews (left join) */
SELECT H.name, Rv.rating
FROM Hotels H
LEFT JOIN Reviews Rv ON H.H_id = Rv.H_id;

/* 19. Rooms priced above average (subquery) */
SELECT * FROM Rooms WHERE price > (SELECT AVG(price) FROM Rooms);

/* 20. Most expensive room per hotel (correlated subquery) */
SELECT * FROM Rooms r WHERE price = (SELECT MAX(price) FROM Rooms WHERE H_id = r.H_id);

/* 21. Union of guest and employee names */
SELECT fname AS name FROM Guests
UNION
SELECT name FROM Employees;

/* 22. Create a view of available rooms */
CREATE OR REPLACE VIEW Available_Rooms AS
SELECT R_id, H_id, price FROM Rooms WHERE status = 'Available';

/* 23. Drop the view */
DROP VIEW IF EXISTS Available_Rooms;

/* 24. Trigger: After booking insert, mark room as occupied */
DELIMITER //
CREATE TRIGGER after_booking
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    UPDATE Rooms SET status = 'Occupied' WHERE R_id = NEW.R_id;
END;
//
DELIMITER ;

/* 25. Transaction: Reserve a room and create booking */
START TRANSACTION;
UPDATE Rooms SET status = 'Reserved' WHERE R_id = 10;
INSERT INTO Bookings (G_id, R_id, check_in, check_out, status)
VALUES (5, 10, '2025-09-01', '2025-09-05', 'Confirmed');
COMMIT;

/* 26. Concatenate first and last name */
SELECT CONCAT(fname, ' ', lname) AS full_name FROM Guests;

/* 27. Calculate nights stayed */
SELECT B_id, DATEDIFF(check_out, check_in) AS nights FROM Bookings;

/* 28. Conditional display: Phone status */
SELECT fname,
       CASE WHEN ph IS NULL THEN 'No Phone' ELSE ph END AS phone_status
FROM Guests;
