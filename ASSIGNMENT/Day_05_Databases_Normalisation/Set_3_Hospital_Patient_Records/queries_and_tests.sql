-- Task 3: Create DB, rename table, drop and recreate DB
CREATE DATABASE hospital_sandbox_db;
USE hospital_sandbox_db;
CREATE TABLE temp_notes (id INT PRIMARY KEY, note VARCHAR(50)) ENGINE=InnoDB;
RENAME TABLE temp_notes TO clinical_notes;
SHOW TABLES;
DROP DATABASE hospital_sandbox_db;
CREATE DATABASE hospital_sandbox_db;
DROP DATABASE hospital_sandbox_db;

-- Task 4: INSERT, UPDATE, DELETE
USE hospital_records_db;
INSERT INTO patients (patient_name, address) VALUES ('Siva R', '22 Cherry Rd, Salem');
UPDATE billing SET bill_status = 'PAID' WHERE bill_id = 2;
DELETE FROM patients WHERE patient_id = 5;

-- Patients visited in November 2026
SELECT p.patient_name, v.visit_date, v.diagnosis, b.bill_amount, b.bill_status
FROM visits v
JOIN patients p ON v.patient_id = p.patient_id
JOIN billing b ON v.visit_id = b.visit_id
WHERE v.visit_date BETWEEN '2026-11-01' AND '2026-11-30';

-- Doctors by department
SELECT d.department_name, doc.doctor_name
FROM doctors doc
JOIN departments d ON doc.department_id = d.department_id
ORDER BY d.department_name;