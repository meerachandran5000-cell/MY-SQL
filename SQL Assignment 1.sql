CREATE DATABASE Employee;
USE Employee;
CREATE TABLE Department (
    Department_id INT PRIMARY KEY,
    Department_Name VARCHAR (100)
);
CREATE TABLE Location (
    Location_id INT PRIMARY KEY AUTO_INCREMENT,
    Location VARCHAR (30)
    );
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES department(department_id),

    FOREIGN KEY (location_id)
    REFERENCES location(location_id)
);
ALTER TABLE employees
ADD email VARCHAR(100) UNIQUE;
ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(200);
ALTER TABLE employees
DROP COLUMN age;
ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;
RENAME TABLE department TO Departments_Info;
RENAME TABLE location TO Locations;
TRUNCATE TABLE employees;
DROP TABLE employees;
DROP DATABASE employee;
DROP DATABASE IF EXISTS employee;

CREATE DATABASE employee;

USE employee;
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES location(location_id)
);