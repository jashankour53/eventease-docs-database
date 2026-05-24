-- =====================================================
-- EventEase Booking Management Portal
-- Database Creation Script
-- Database: eventease_db
-- =====================================================

CREATE DATABASE IF NOT EXISTS eventease_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE eventease_db;

-- =====================================================
-- Table: users
-- Purpose: Stores registered client and admin users
-- =====================================================

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  role ENUM('client', 'admin') NOT NULL DEFAULT 'client',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Table: packages
-- Purpose: Stores event packages offered by EventEase Planners
-- =====================================================

CREATE TABLE IF NOT EXISTS packages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  package_name VARCHAR(100) NOT NULL,
  description TEXT NOT NULL,
  base_price DECIMAL(10,2) NOT NULL,
  estimated_preparation VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Table: booking_requests
-- Purpose: Stores event booking requests submitted by clients
-- =====================================================

CREATE TABLE IF NOT EXISTS booking_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  package_id INT NOT NULL,
  event_title VARCHAR(150) NOT NULL,
  description TEXT NOT NULL,
  event_date DATE NOT NULL,
  estimated_budget DECIMAL(10,2) NOT NULL,
  special_requirements TEXT,
  status ENUM('Pending', 'In Progress', 'Completed', 'Rejected') NOT NULL DEFAULT 'Pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

  CONSTRAINT fk_booking_requests_user
    FOREIGN KEY (user_id)
    REFERENCES users(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

  CONSTRAINT fk_booking_requests_package
    FOREIGN KEY (package_id)
    REFERENCES packages(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

-- =====================================================
-- Indexes
-- =====================================================

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_booking_requests_user_id ON booking_requests(user_id);
CREATE INDEX idx_booking_requests_package_id ON booking_requests(package_id);
CREATE INDEX idx_booking_requests_status ON booking_requests(status);
