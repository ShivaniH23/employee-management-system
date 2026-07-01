-- Database initialization script for EMS CORE

-- 1. Create the employee table
CREATE TABLE IF NOT EXISTS employee (
    empid INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    age INT,
    gender VARCHAR(15),
    salary DOUBLE PRECISION,
    role VARCHAR(50),
    address VARCHAR(255),
    phone BIGINT
);

-- 2. Seed default Administrator account (username: admin@company.com, password: admin)
-- The password hash below corresponds to SHA-256("adminadmin@company.com")
INSERT INTO employee (empid, name, email, password, age, gender, salary, role, address, phone)
VALUES (
    1, 
    'System Admin', 
    'admin@company.com', 
    'a61f26f5b64e62f9384e938f267ab568b90489d13b6d205ed474b612f9f33c6d', 
    30, 
    'Male', 
    120000.00, 
    'System Administrator', 
    'Secure Mainframe HQ', 
    9999999999
) 
ON CONFLICT (empid) DO NOTHING;
