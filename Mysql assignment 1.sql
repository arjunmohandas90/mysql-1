-- MySQL Assignment 1: DDL Commands and Constraints
-- Employee database
-- Run this script from top to bottom in MySQL Workbench.

-- 1. Database recreation and table creation
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- Departments: unique ID and required, unique department name
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Location: automatically generated ID and required, unique location name
CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);

-- Employees: constraints and links to Departments and Location
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F') NOT NULL,
    age INT NOT NULL,
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    CONSTRAINT chk_employee_age CHECK (age >= 18),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),
    CONSTRAINT fk_employee_location
        FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

-- 2. Sample data (for demonstration, like the reference SQL file)
INSERT INTO Departments (department_id, department_name)
VALUES
    (101, 'HR'),
    (102, 'Software'),
    (103, 'Finance');

INSERT INTO Location (location)
VALUES
    ('Kochi'),
    ('Calicut'),
    ('Trivandrum');

INSERT INTO Employees
    (employee_id, employee_name, gender, age, hire_date,
     designation, department_id, location_id, salary)
VALUES
    (1, 'Rahul Sharma', 'M', 28, '2024-01-15',
     'Software Engineer', 102, 3, 45000.00),
    (2, 'Priya Nair', 'F', 32, '2023-06-10',
     'HR Manager', 101, 1, 55000.00),
    (3, 'John Smith', 'M', 40, '2022-03-20',
     'Financial Analyst', 103, 2, 60000.00);

-- View the created tables and sample records
SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employees;

-- 3. Table alteration examples
-- Add an email column
ALTER TABLE Employees
ADD COLUMN email VARCHAR(100);

-- Widen designation to support longer values
ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(150);

-- Rename hire_date to date_of_joining
ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

-- Remove the age check constraint before dropping the age column
ALTER TABLE Employees
DROP CHECK chk_employee_age;

ALTER TABLE Employees
DROP COLUMN age;

-- Confirm the altered structure/data
SELECT * FROM Employees;

-- 4. Table renaming examples
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

SELECT * FROM Departments_Info;
SELECT * FROM Locations;

-- 5. Table truncation example
-- Removes all rows from Employees while keeping its table structure.
TRUNCATE TABLE Employees;
SELECT * FROM Employees;

-- 6. Table and database dropping examples
-- Drop the Employees table, then drop the employee database.
DROP TABLE Employees;
DROP DATABASE employee;
