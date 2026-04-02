-- 1. Create the database
CREATE DATABASE IF NOT EXISTS password_manager;

-- 2. Create the app user
CREATE USER IF NOT EXISTS 'pm_user'@'localhost' IDENTIFIED BY 'StrongPasswordHere';
GRANT ALL PRIVILEGES ON password_manager.* TO 'pm_user'@'localhost';
FLUSH PRIVILEGES;

-- 3. Use the database
USE password_manager;

-- 4. Create the table for storing password entries
CREATE TABLE IF NOT EXISTS password_records (
    id INT AUTO_INCREMENT PRIMARY KEY,
    account_owner VARCHAR(255) NOT NULL,
    account_name VARCHAR(255) NOT NULL,
    account_username VARCHAR(255) NOT NULL,
    account_password VARCHAR(255) NOT NULL
);
