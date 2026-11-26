-- =============================================================================
-- TABLE AND DINE - RESTAURANT TABLE MANAGEMENT AND FOOD ORDERING SYSTEM
-- Database: table_and_dine
-- Compatible with: MySQL 8.0+ / MySQL Workbench
-- =============================================================================

DROP DATABASE IF EXISTS table_and_dine;
CREATE DATABASE table_and_dine CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE table_and_dine;

-- 1. USERS TABLE (Stores Customers and Administrators)
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('CUSTOMER', 'ADMIN') NOT NULL DEFAULT 'CUSTOMER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. MENU ITEMS TABLE (Categorized Food and Beverages)
CREATE TABLE Menu_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    description TEXT,
    category ENUM('Starters', 'Main Course', 'Biryani', 'Desserts', 'Beverages') NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    image VARCHAR(255),
    availability BOOLEAN NOT NULL DEFAULT TRUE
);

-- 3. RESTAURANT TABLES (Physical Dining Tables & Capacities)
CREATE TABLE Restaurant_Tables (
    table_id INT AUTO_INCREMENT PRIMARY KEY,
    table_number VARCHAR(20) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    status ENUM('AVAILABLE', 'OCCUPIED', 'RESERVED', 'MAINTENANCE') NOT NULL DEFAULT 'AVAILABLE'
);

-- 4. RESERVATIONS TABLE (Table Bookings with Conflict Checking)
CREATE TABLE Reservations (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    table_id INT NOT NULL,
    reservation_date DATE NOT NULL,
    reservation_time TIME NOT NULL,
    guests INT NOT NULL,
    special_requests TEXT,
    status ENUM('PENDING', 'CONFIRMED', 'CANCELLED') NOT NULL DEFAULT 'CONFIRMED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (table_id) REFERENCES Restaurant_Tables(table_id) ON DELETE CASCADE
);

-- 5. ORDERS TABLE (Customer Food Orders)
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) NOT NULL,
    order_status ENUM('PENDING', 'PREPARING', 'READY', 'COMPLETED', 'CANCELLED') NOT NULL DEFAULT 'PENDING',
    delivery_address TEXT,
    payment_method VARCHAR(50) DEFAULT 'Cash on Delivery',
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 6. ORDER ITEMS TABLE (Individual Items inside an Order)
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES Menu_Items(item_id) ON DELETE CASCADE
);

-- =============================================================================
-- SAMPLE DATA INSERTION
-- Password for all default accounts is: admin123 (for admin) / customer123 (for customers)
-- SHA-256 Hashes:
-- admin123    -> 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- customer123 -> a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3
-- Note: PasswordUtil also supports plain text fallback for beginner convenience!
-- =============================================================================

INSERT INTO Users (name, email, phone, password, role) VALUES 
('Head Chef & Manager', 'admin@tableanddine.com', '9876543210', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'ADMIN'),
('Rahul Sharma', 'rahul@gmail.com', '9876543211', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'CUSTOMER'),
('Priya Patel', 'priya@gmail.com', '9876543212', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'CUSTOMER');

-- Insert 16 Menu Items across 5 Categories
INSERT INTO Menu_Items (item_name, description, category, price, image, availability) VALUES 
-- Starters
('Paneer Tikka Angara', 'Cottage cheese cubes marinated in fiery tandoori spices and smoked over charcoal', 'Starters', 280.00, 'https://images.unsplash.com/photo-1599488615731-7e5c2823ff28?w=500&auto=format&fit=crop&q=60', TRUE),
('Crispy Chicken Wings', 'Tender chicken wings glazed in sweet and spicy chili honey garlic sauce', 'Starters', 320.00, 'https://images.unsplash.com/photo-1527477378378-005c56c7e6c4?w=500&auto=format&fit=crop&q=60', TRUE),
('Dahi Ke Kebab', 'Silky hung yogurt patties infused with cardamom, mint, and roasted gram flour', 'Starters', 260.00, 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=500&auto=format&fit=crop&q=60', TRUE),
('Tandoori Malai Broccoli', 'Charred broccoli florets smothered in velvety cream cheese, cashew paste and mace', 'Starters', 290.00, 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=500&auto=format&fit=crop&q=60', TRUE),

-- Main Course
('Butter Chicken Delhi Style', 'Tandoori pulled chicken simmered in rich satin-smooth tomato, butter and fenugreek gravy', 'Main Course', 420.00, 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=500&auto=format&fit=crop&q=60', TRUE),
('Paneer Lababdar', 'Succulent cottage cheese chunks folded into creamy spiced tomato and onion reduction', 'Main Course', 360.00, 'https://images.unsplash.com/photo-1631452180519-c014fe946bc7?w=500&auto=format&fit=crop&q=60', TRUE),
('Dal Makhani 24-Hour', 'Black lentils slow cooked overnight on charcoal embers with churned butter and dairy cream', 'Main Course', 310.00, 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=500&auto=format&fit=crop&q=60', TRUE),
('Kadai Murgh Peshawari', 'Boneless chicken stir fried with crunchy bell peppers, coriander seeds and crushed red chilies', 'Main Course', 390.00, 'https://images.unsplash.com/photo-1626777552726-4a6b54c97e46?w=500&auto=format&fit=crop&q=60', TRUE),

-- Biryani
('Hyderabadi Dum Chicken Biryani', 'Fragrant long-grain basmati rice layered with spiced chicken and saffron, slow-cooked in sealed handi', 'Biryani', 380.00, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=500&auto=format&fit=crop&q=60', TRUE),
('Royal Mutton Dum Biryani', 'Tender baby goat meat marinated with potli masala, layered with aged basmati rice and fried onions', 'Biryani', 490.00, 'https://images.unsplash.com/photo-1633945274405-b6c8069047b0?w=500&auto=format&fit=crop&q=60', TRUE),
('Subz Nizami Biryani', 'Seasonal garden vegetables, golden paneer, saffron milk and whole aromatic spices', 'Biryani', 320.00, 'https://images.unsplash.com/photo-1645177628172-a94c1f96e6db?w=500&auto=format&fit=crop&q=60', TRUE),

-- Desserts
('Warm Gulab Jamun with Rabdi', 'Mawa dumplings soaked in cardamom rose syrup served atop chilled thickened saffron milk', 'Desserts', 180.00, 'https://images.unsplash.com/photo-1589119908995-c6837fa14d48?w=500&auto=format&fit=crop&q=60', TRUE),
('Saffron Pistachio Kulfi', 'Traditional slow-reduced frozen milk dessert loaded with roasted pistachio slivers', 'Desserts', 160.00, 'https://images.unsplash.com/photo-1570197788417-0e82375c9371?w=500&auto=format&fit=crop&q=60', TRUE),
('Molten Chocolate Lava Cake', 'Warm Belgian chocolate cake with a decadent gooey center and vanilla ice cream', 'Desserts', 220.00, 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=500&auto=format&fit=crop&q=60', TRUE),

-- Beverages
('Royal Mango Lassi', 'Sweet churned yogurt smoothie blended with Alphonso mango pulp and cardamom', 'Beverages', 140.00, 'https://images.unsplash.com/photo-1546173159-315724a31696?w=500&auto=format&fit=crop&q=60', TRUE),
('Fresh Mint Mojito', 'Crushed fresh garden mint, lime wedges, simple syrup and sparkling club soda over crushed ice', 'Beverages', 150.00, 'https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd?w=500&auto=format&fit=crop&q=60', TRUE);

-- Insert 10 Restaurant Tables
INSERT INTO Restaurant_Tables (table_number, capacity, status) VALUES 
('T-01 (Window Cozy)', 2, 'AVAILABLE'),
('T-02 (Romantic Nook)', 2, 'AVAILABLE'),
('T-03 (Garden Veranda)', 4, 'AVAILABLE'),
('T-04 (Central Dining)', 4, 'AVAILABLE'),
('T-05 (Terrace Breezeway)', 4, 'AVAILABLE'),
('T-06 (Family Booth)', 6, 'AVAILABLE'),
('T-07 (Courtyard View)', 6, 'AVAILABLE'),
('T-08 (Executive Round)', 8, 'AVAILABLE'),
('T-09 (Imperial Table)', 8, 'AVAILABLE'),
('T-10 (VIP Private Lounge)', 12, 'AVAILABLE');

-- Insert Sample Past Reservation
INSERT INTO Reservations (user_id, table_id, reservation_date, reservation_time, guests, special_requests, status) VALUES 
(2, 3, CURRENT_DATE + INTERVAL 1 DAY, '19:30:00', 4, 'Window seat preferred, celebrating wedding anniversary', 'CONFIRMED'),
(3, 8, CURRENT_DATE + INTERVAL 2 DAY, '20:00:00', 7, 'High chairs for toddler requested', 'PENDING');

-- Insert Sample Past Order
INSERT INTO Orders (user_id, order_date, total_amount, order_status, delivery_address, payment_method) VALUES 
(2, NOW() - INTERVAL 2 HOUR, 890.00, 'PREPARING', 'Flat 402, Green Valley Apartments, MG Road', 'Cash on Delivery');

-- Insert Sample Order Items
INSERT INTO Order_Items (order_id, item_id, quantity, price) VALUES 
(1, 5, 1, 420.00), -- Butter Chicken
(1, 9, 1, 380.00), -- Hyderabadi Biryani
(1, 16, 1, 90.00);  -- Fresh Mint Mojito
