CREATE DATABASE hospital_records_db;
USE hospital_records_db;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(60) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
) ENGINE=InnoDB;

CREATE TABLE patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE visits (
    visit_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL CHECK (visit_date BETWEEN '2020-01-01' AND '2099-12-31'),
    diagnosis VARCHAR(200) NOT NULL,
    prescription VARCHAR(250),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
) ENGINE=InnoDB;

CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10, 2) NOT NULL CHECK (bill_amount >= 0),
    bill_status VARCHAR(20) NOT NULL DEFAULT 'OPEN' CHECK (bill_status IN ('OPEN', 'PAID', 'CANCELLED')),
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
) ENGINE=InnoDB;