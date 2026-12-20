USE day6_telecom_billing;

-- Task 3.1: Total call minutes per plan
SELECT
    p.plan_name,
    COALESCE(SUM(cr.duration_minutes), 0) AS total_call_minutes
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY p.plan_name
ORDER BY total_call_minutes DESC;

-- Task 3.2: Subscribers exceeding their data limit
SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit_mb,
    SUM(cr.data_used_mb) AS total_data_used_mb,
    SUM(cr.data_used_mb) - p.data_limit_mb AS excess_mb
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_mb
HAVING SUM(cr.data_used_mb) > p.data_limit_mb
ORDER BY excess_mb DESC;

-- Task 3.3: Month-wise revenue (Paid invoices)
SELECT
    DATE_FORMAT(billing_month, '%Y-%m') AS bill_month,
    COUNT(invoice_id) AS paid_invoices,
    ROUND(SUM(amount_due), 2) AS total_revenue
FROM invoices
WHERE payment_status = 'Paid'
GROUP BY bill_month
ORDER BY bill_month;

-- Task 3.4: Invoices overdue by more than 15 days (soft-coded with CURDATE())
SELECT
    CONCAT('INV-', LPAD(i.invoice_id, 5, '0')) AS formatted_invoice_no,
    s.subscriber_name,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS days_overdue,
    CASE
        WHEN DATEDIFF(CURDATE(), i.due_date) > 30 THEN 'Critical Overdue (>30 days)'
        WHEN DATEDIFF(CURDATE(), i.due_date) > 15 THEN 'Overdue (>15 days)'
        ELSE 'Within Grace Period'
    END AS due_status,
    i.amount_due
FROM invoices i
JOIN subscribers s ON i.subscriber_id = s.subscriber_id
WHERE i.payment_status = 'Unpaid'
  AND DATEDIFF(CURDATE(), i.due_date) > 15
ORDER BY days_overdue DESC;

-- Task 3.5: Subscribers with no usage
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle,
    p.plan_name
FROM subscribers s
JOIN plans p ON s.plan_id = p.plan_id
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
WHERE cr.record_id IS NULL
ORDER BY s.subscriber_id;

-- Task 3.6: ARPU (Average Revenue Per User) by circle
SELECT
    s.circle,
    COUNT(DISTINCT s.subscriber_id) AS total_subscribers,
    ROUND(SUM(i.amount_due), 2) AS total_billed_revenue,
    ROUND(SUM(i.amount_due) / COUNT(DISTINCT s.subscriber_id), 2) AS arpu
FROM subscribers s
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY s.circle
ORDER BY arpu DESC;

-- Task 3.7: Plan popularity
SELECT
    p.plan_name,
    p.monthly_rental,
    COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON p.plan_id = s.plan_id
GROUP BY p.plan_name, p.monthly_rental
ORDER BY subscriber_count DESC, p.plan_name;

-- Task 3.8: Top-10 data consumers
SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle,
    COALESCE(SUM(cr.data_used_mb), 0) AS total_data_mb
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, s.circle
ORDER BY total_data_mb DESC
LIMIT 10;

-- Task 3: Effect of NULL on SUM and AVG, fixed with COALESCE / IFNULL
SELECT
    COUNT(*) AS total_subscribers,
    COUNT(cr.duration_minutes) AS subscribers_with_usage,
    SUM(cr.duration_minutes) AS sum_with_nulls_ignored,
    ROUND(AVG(cr.duration_minutes), 2) AS avg_ignoring_nulls,
    ROUND(AVG(COALESCE(cr.duration_minutes, 0)), 2) AS avg_with_coalesce_zero,
    ROUND(AVG(IFNULL(cr.duration_minutes, 0)), 2) AS avg_with_ifnull_zero
FROM subscribers s
LEFT JOIN call_records cr ON s.subscriber_id = cr.subscriber_id;

-- Task 4: Revenue per plan and circle (JOIN + GROUP BY + SUM)
SELECT
    p.plan_name,
    s.circle,
    COUNT(DISTINCT s.subscriber_id) AS subscribers,
    ROUND(SUM(i.amount_due), 2) AS total_revenue
FROM plans p
JOIN subscribers s ON p.plan_id = s.plan_id
JOIN invoices i ON s.subscriber_id = i.subscriber_id
GROUP BY p.plan_name, s.circle
ORDER BY p.plan_name, total_revenue DESC;