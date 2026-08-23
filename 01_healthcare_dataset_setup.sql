-- Create Healthcare Database
CREATE DATABASE HealthcareDB;

USE HealthcareDB;

-- Create Patients Table
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    gender VARCHAR(10),
    age INT,
    admission_date DATE,
    discharge_date DATE,
    diagnosis VARCHAR(100),
    hospital VARCHAR(100),
    doctor VARCHAR(100),
    treatment_cost DECIMAL(12,2),
    insurance_provider VARCHAR(100)
);

-- Insert Sample Healthcare Patient Records
INSERT INTO patients (
    patient_id,
    patient_name,
    gender,
    age,
    admission_date,
    discharge_date,
    diagnosis,
    hospital,
    doctor,
    treatment_cost,
    insurance_provider
)
VALUES
(1, 'Arun Kumar', 'Male', 45, '2025-01-10', '2025-01-15', 'Diabetes', 'City Hospital', 'Dr. Sharma', 25000.00, 'HealthPlus'),
(2, 'Anjali Nair', 'Female', 32, '2025-01-12', '2025-01-16', 'Asthma', 'Metro Hospital', 'Dr. Mehta', 18000.00, 'MediCare'),
(3, 'Rahul Menon', 'Male', 58, '2025-02-05', '2025-02-12', 'Heart Disease', 'City Hospital', 'Dr. Sharma', 85000.00, 'HealthPlus'),
(4, 'Sneha Joseph', 'Female', 27, '2025-02-10', '2025-02-14', 'Fever', 'General Hospital', 'Dr. Thomas', 12000.00, 'CareSecure'),
(5, 'Vijay Kumar', 'Male', 65, '2025-03-01', '2025-03-10', 'Diabetes', 'Metro Hospital', 'Dr. Mehta', 35000.00, 'MediCare'),
(6, 'Meera Das', 'Female', 40, '2025-03-08', '2025-03-13', 'Asthma', 'City Hospital', 'Dr. Sharma', 22000.00, 'HealthPlus'),
(7, 'Joseph Mathew', 'Male', 52, '2025-04-02', '2025-04-09', 'Heart Disease', 'General Hospital', 'Dr. Thomas', 95000.00, 'CareSecure'),
(8, 'Priya Raj', 'Female', 36, '2025-04-15', '2025-04-19', 'Migraine', 'Metro Hospital', 'Dr. Mehta', 15000.00, 'MediCare'),
(9, 'Akhil Varghese', 'Male', 29, '2025-05-05', '2025-05-08', 'Fever', 'City Hospital', 'Dr. Sharma', 10000.00, 'HealthPlus'),
(10, 'Lakshmi Devi', 'Female', 61, '2025-05-20', '2025-05-28', 'Diabetes', 'General Hospital', 'Dr. Thomas', 42000.00, 'CareSecure'),
(11, 'Nikhil Paul', 'Male', 48, '2025-06-01', '2025-06-07', 'Heart Disease', 'Metro Hospital', 'Dr. Mehta', 78000.00, 'MediCare'),
(12, 'Divya Nair', 'Female', 34, '2025-06-10', '2025-06-14', 'Asthma', 'City Hospital', 'Dr. Sharma', 20000.00, 'HealthPlus');
