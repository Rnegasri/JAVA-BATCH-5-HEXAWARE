CREATE DATABASE IF NOT EXISTS day6_telecom_billing;
USE day6_telecom_billing;

CREATE TABLE IF NOT EXISTS plans (
    plan_id INT PRIMARY KEY AUTO_INCREMENT,
    plan_name VARCHAR(60) NOT NULL,
    monthly_rental DECIMAL(10, 2) NOT NULL,
    data_limit_mb INT NOT NULL
);
CREATE TABLE IF NOT EXISTS subscribers (
    subscriber_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_name VARCHAR(100) NOT NULL,
    circle VARCHAR(50) NOT NULL,
    plan_id INT NOT NULL,
    activation_date DATE NOT NULL,
    FOREIGN KEY (plan_id) REFERENCES plans(plan_id)
);

CREATE TABLE IF NOT EXISTS call_records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    call_date DATE NOT NULL,
    duration_minutes INT NOT NULL,
    data_used_mb INT NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);

CREATE TABLE IF NOT EXISTS invoices (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT NOT NULL,
    billing_month DATE NOT NULL,
    due_date DATE NOT NULL,
    amount_due DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (subscriber_id) REFERENCES subscribers(subscriber_id)
);