-- =====================================================
-- EventEase Booking Management Portal
-- Seed Data Script
-- Database: eventease_db
-- =====================================================

USE eventease_db;

INSERT INTO packages (package_name, description, base_price, estimated_preparation)
VALUES
(
  'Venue Booking',
  'Venue coordination package for small business events, community gatherings, seminars, workshops, and private functions.',
  120.00,
  '3-5 business days'
),
(
  'Catering Package',
  'Catering arrangement package for event menus, guest count planning, refreshment coordination, and service scheduling.',
  180.00,
  '4-7 business days'
),
(
  'Photography Package',
  'Event photography package for conferences, birthdays, corporate functions, social events, and promotional coverage.',
  150.00,
  '2-4 business days'
),
(
  'Decoration Package',
  'Event decoration package for themed styling, table setup, stage decoration, signage, and venue presentation.',
  100.00,
  '2-3 business days'
);

-- Important:
-- Users should be created through the backend registration API.
-- This ensures passwords are stored securely using bcrypt hashing.
--
-- After creating the admin user through the API, run:
--
-- UPDATE users
-- SET role = 'admin'
-- WHERE email = 'admin@eventease.com';
