-- ============================================
-- Event Management System - Database Schema
-- ============================================

-- Drop database if exists (CAUTION: This will delete all data)
DROP DATABASE IF EXISTS event_management_system;

-- Create database
CREATE DATABASE event_management_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Use the database
USE event_management_system;

-- ============================================
-- Table: users
-- Description: Stores all users (admin, organizer, attendee)
-- ============================================
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15),
    role ENUM('admin', 'organizer', 'attendee') DEFAULT 'attendee',
    status ENUM('active', 'pending', 'blocked') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Table: events
-- Description: Stores all event information
-- ============================================
CREATE TABLE events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    organizer_id INT NOT NULL,
    event_title VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(50),
    venue VARCHAR(200),
    event_date DATE NOT NULL,
    event_time TIME NOT NULL,
    ticket_price DECIMAL(10,2) DEFAULT 0.00,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    banner_image VARCHAR(255),
    status ENUM('active', 'cancelled', 'completed') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (organizer_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_event_date (event_date),
    INDEX idx_status (status),
    INDEX idx_category (category),
    INDEX idx_organizer (organizer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Table: registrations
-- Description: Stores all event bookings
-- ============================================
CREATE TABLE registrations (
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tickets_booked INT DEFAULT 1,
    total_amount DECIMAL(10,2),
    payment_status ENUM('pending', 'completed', 'refunded') DEFAULT 'completed',
    qr_code VARCHAR(255),
    FOREIGN KEY (event_id) REFERENCES events(event_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_event (event_id),
    INDEX idx_user (user_id),
    INDEX idx_booking_date (booking_date),
    UNIQUE KEY unique_booking (event_id, user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Insert Default Admin User
-- ============================================
INSERT INTO users (full_name, email, password, role, status) 
VALUES ('System Admin', 'admin@event.com', 'admin123', 'admin', 'active');

-- ============================================
-- Insert Sample Organizers
-- ============================================
INSERT INTO users (full_name, email, password, phone, role, status) VALUES
('Raj Kumar', 'raj@events.com', 'raj123', '9876543210', 'organizer', 'active'),
('Priya Sharma', 'priya@events.com', 'priya123', '9876543211', 'organizer', 'active'),
('Amit Patel', 'amit@events.com', 'amit123', '9876543212', 'organizer', 'active');

-- ============================================
-- Insert Sample Attendees
-- ============================================
INSERT INTO users (full_name, email, password, phone, role, status) VALUES
('Vikram Singh', 'vikram@gmail.com', 'vikram123', '9876543220', 'attendee', 'active'),
('Neha Verma', 'neha@gmail.com', 'neha123', '9876543221', 'attendee', 'active'),
('Rohit Malhotra', 'rohit@gmail.com', 'rohit123', '9876543222', 'attendee', 'active');

-- ============================================
-- Insert Sample Events
-- ============================================
INSERT INTO events (organizer_id, event_title, description, category, venue, event_date, event_time, ticket_price, total_seats, available_seats, banner_image, status) VALUES
(2, 'Tech Summit 2025', 'Annual technology conference featuring industry leaders and innovators. Learn about AI, Cloud Computing, and emerging technologies.', 'Technology', 'India Habitat Centre, New Delhi', '2025-11-15', '09:00:00', 2500.00, 500, 500, 'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800', 'active'),

(2, 'Startup Pitch Night', 'Watch innovative startups pitch their ideas to investors. Network with entrepreneurs and VCs.', 'Business', 'WeWork, Bangalore', '2025-11-20', '18:00:00', 500.00, 100, 100, 'https://images.unsplash.com/photo-1559136555-9303baea8ebd?w=800', 'active'),

(3, 'Rock Music Festival', 'Two-day music festival featuring top rock bands from across the country. Food, drinks, and camping available.', 'Music', 'Kingdom of Dreams, Gurgaon', '2025-12-10', '16:00:00', 1500.00, 2000, 2000, 'https://images.unsplash.com/photo-1501281668745-f7f57925c3b4?w=800', 'active'),

(3, 'Stand-up Comedy Night', 'An evening of laughter with famous comedians. Open mic session included.', 'Entertainment', 'Phoenix Marketcity, Mumbai', '2025-11-25', '19:30:00', 800.00, 300, 300, 'https://images.unsplash.com/photo-1585699324551-f6c309eedeca?w=800', 'active'),

(4, 'Marathon for Health', '21K marathon to promote health and fitness. Registration includes t-shirt and medal.', 'Sports', 'Marine Drive, Mumbai', '2025-12-05', '06:00:00', 600.00, 5000, 5000, 'https://images.unsplash.com/photo-1452626038306-9aae5e071dd3?w=800', 'active'),

(4, 'Digital Marketing Workshop', 'Learn SEO, Social Media Marketing, and Google Ads from industry experts.', 'Education', 'IIT Delhi Campus', '2025-11-18', '10:00:00', 1200.00, 150, 150, 'https://images.unsplash.com/photo-1432888498266-38ffec3eaf0a?w=800', 'active'),

(2, 'Food & Wine Festival', 'Taste cuisines from around the world. Wine tasting and cooking demonstrations included.', 'Entertainment', 'Select Citywalk, Delhi', '2025-12-01', '12:00:00', 1000.00, 800, 800, 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800', 'active'),

(3, 'Yoga & Wellness Retreat', 'Weekend retreat focused on yoga, meditation, and holistic wellness. Meals and accommodation included.', 'Sports', 'Rishikesh, Uttarakhand', '2025-11-30', '07:00:00', 5000.00, 50, 50, 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=800', 'active');

-- ============================================
-- Insert Sample Registrations
-- ============================================
INSERT INTO registrations (event_id, user_id, tickets_booked, total_amount, payment_status) VALUES
(1, 5, 2, 5000.00, 'completed'),
(1, 6, 1, 2500.00, 'completed'),
(2, 5, 1, 500.00, 'completed'),
(3, 6, 3, 4500.00, 'completed'),
(4, 7, 2, 1600.00, 'completed'),
(5, 5, 1, 600.00, 'completed'),
(6, 6, 1, 1200.00, 'completed'),
(7, 7, 2, 2000.00, 'completed');

-- Update available seats after bookings
UPDATE events SET available_seats = available_seats - 2 WHERE event_id = 1;
UPDATE events SET available_seats = available_seats - 1 WHERE event_id = 1;
UPDATE events SET available_seats = available_seats - 1 WHERE event_id = 2;
UPDATE events SET available_seats = available_seats - 3 WHERE event_id = 3;
UPDATE events SET available_seats = available_seats - 2 WHERE event_id = 4;
UPDATE events SET available_seats = available_seats - 1 WHERE event_id = 5;
UPDATE events SET available_seats = available_seats - 1 WHERE event_id = 6;
UPDATE events SET available_seats = available_seats - 2 WHERE event_id = 7;

-- ============================================
-- Useful Queries for Testing
-- ============================================

-- View all users
-- SELECT * FROM users;

-- View all events with organizer names
-- SELECT e.*, u.full_name as organizer_name 
-- FROM events e 
-- JOIN users u ON e.organizer_id = u.user_id;

-- View all registrations with details
-- SELECT r.*, e.event_title, u.full_name 
-- FROM registrations r 
-- JOIN events e ON r.event_id = e.event_id 
-- JOIN users u ON r.user_id = u.user_id;

-- Get event statistics
-- SELECT 
--     e.event_title,
--     COUNT(r.registration_id) as total_bookings,
--     SUM(r.tickets_booked) as total_tickets,
--     SUM(r.total_amount) as revenue
-- FROM events e
-- LEFT JOIN registrations r ON e.event_id = r.event_id
-- GROUP BY e.event_id;

-- ============================================
-- End of Schema
-- ============================================