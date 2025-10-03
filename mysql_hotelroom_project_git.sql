-- Drop and create database
DROP DATABASE IF EXISTS hotel_room;
CREATE DATABASE hotel_room;
USE hotel_room;

-- Guests Table
CREATE TABLE guests (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(200)
) ENGINE=InnoDB;

-- Rooms Table
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type VARCHAR(50),     -- Single, Double, Suite
    price DECIMAL(10,2),
    status ENUM('Available','Booked','Maintenance') DEFAULT 'Available'
) ENGINE=InnoDB;

-- Bookings Table
CREATE TABLE bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT,
    room_id INT,
    check_in DATE,
    check_out DATE,
    status ENUM('Booked','Checked-In','Checked-Out','Cancelled') DEFAULT 'Booked',
    FOREIGN KEY (guest_id) REFERENCES guests(guest_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
) ENGINE=InnoDB;

-- Payments Table
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    method ENUM('Cash','Card','UPI','Online'),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
) ENGINE=InnoDB;

-- Insert Sample Guests
INSERT INTO guests (name, email, phone, address) VALUES
('John Doe', 'john@example.com', '9876543210', 'New York'),
('Alice Smith', 'alice@example.com', '9876500000', 'California');

-- Insert Sample Rooms
INSERT INTO rooms (room_number, room_type, price, status) VALUES
('101', 'Single', 2000, 'Available'),
('102', 'Double', 3500, 'Available'),
('201', 'Suite', 6000, 'Available');

-- Insert Sample Bookings
INSERT INTO bookings (guest_id, room_id, check_in, check_out, status) VALUES
(1, 2, '2025-10-05', '2025-10-08', 'Booked'),
(2, 3, '2025-10-10', '2025-10-15', 'Booked');

-- Insert Sample Payments
INSERT INTO payments (booking_id, amount, payment_date, method) VALUES
(1, 3500, '2025-10-02', 'Card'),
(2, 6000, '2025-10-02', 'Online');
