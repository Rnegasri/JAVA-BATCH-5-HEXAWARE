USE hospital_records_db;

INSERT INTO departments (department_name) VALUES
('Cardiology'), ('Orthopedics'), ('General Medicine'), ('Dermatology');

INSERT INTO doctors (doctor_name, department_id) VALUES
('Dr. Kavitha S', 1),
('Dr. Rajesh K', 2),
('Dr. Meenakshi Rao', 3),
('Dr. Arvind Pillai', 1);

INSERT INTO patients (patient_name, address) VALUES
('Deepak S', '14 Saradha Rd, Salem'),
('Lakshmi N', '9 Velachery Rd, Chennai'),
('Harish K', '32 Gandhipuram, Coimbatore'),
('Nandhini P', '7 Anna Salai, Madurai');

INSERT INTO visits (patient_id, doctor_id, visit_date, diagnosis, prescription) VALUES
(1, 1, '2026-11-04', 'Mild hypertension', 'Amlodipine 5mg daily'),
(2, 2, '2026-11-18', 'Knee sprain', 'Rest, Ibuprofen 400mg'),
(3, 3, '2026-12-03', 'Seasonal viral fever', 'Paracetamol 650mg SOS'),
(4, 4, '2026-12-10', 'Routine cardiac checkup', 'Vitamin D supplement');

INSERT INTO billing (visit_id, bill_amount, bill_status) VALUES
(1, 1500.00, 'PAID'),
(2, 2200.00, 'OPEN'),
(3, 600.00, 'OPEN'),
(4, 1800.00, 'PAID');