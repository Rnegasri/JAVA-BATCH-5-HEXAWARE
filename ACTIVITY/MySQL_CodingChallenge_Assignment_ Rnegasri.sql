-- Name: R . Nega sri
-- Assignment: Gym Membership Database

CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    plan VARCHAR(20) DEFAULT 'Basic',
    age INT CHECK (age >= 16)
);

CREATE TABLE Visit (
    member_id INT,
    visit_date DATE,
    PRIMARY KEY (member_id, visit_date),
    FOREIGN KEY (member_id) REFERENCES Member(member_id)
);

ALTER TABLE Member ADD COLUMN phone VARCHAR(15);

INSERT INTO Member (name, email, age, phone) VALUES
('Asha', 'asha@mail.com', 25, '9000000001'),
('Bala', 'bala@mail.com', 30, '9000000002'),
('Chitra', 'chitra@mail.com', 22, '9000000003');

INSERT INTO Visit VALUES
(1, '2026-02-01'),
(1, '2026-02-02'),
(2, '2026-02-01'),
(3, '2026-02-03');

UPDATE Member SET plan = 'Premium' WHERE name = 'Bala';
DELETE FROM Visit WHERE member_id = 3;

SELECT * FROM Member;
SELECT * FROM Visit;

SELECT m.name, COUNT(v.visit_date) AS visit_count
FROM Member m
LEFT JOIN Visit v ON m.member_id = v.member_id
GROUP BY m.member_id, m.name
ORDER BY m.name;
