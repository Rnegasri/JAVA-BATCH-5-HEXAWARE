USE day6_insurance_reporting;

-- Task 2.1: Policies expiring in the next 30 days
SELECT
    p.policy_id,
    CONCAT('XXXX-XXXX-', SUBSTRING(p.policy_number, -4)) AS masked_policy_number,
    c.full_name,
    pr.product_name,
    p.end_date,
    DATEDIFF(p.end_date, CURDATE()) AS days_to_expiry
FROM policies p
JOIN customers c ON p.customer_id = c.customer_id
JOIN products pr ON p.product_id = pr.product_id
WHERE p.status = 'Active'
  AND p.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
ORDER BY p.end_date;

-- Task 2.2: Premium per product
SELECT
    pr.product_id,
    pr.product_name,
    pr.product_type,
    COUNT(p.policy_id) AS policy_count,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium
FROM products pr
JOIN policies p ON pr.product_id = p.product_id
JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY pr.product_id, pr.product_name, pr.product_type
ORDER BY total_premium DESC;

-- Task 2.3: Customers with more than one active policy
SELECT
    c.customer_id,
    c.full_name,
    COUNT(p.policy_id) AS active_policies
FROM customers c
JOIN policies p ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY c.customer_id, c.full_name
HAVING COUNT(p.policy_id) > 1
ORDER BY active_policies DESC;

-- Task 2.4 & Task 3: Claim ratio per product above 60% (GROUP BY + HAVING)
SELECT
    pr.product_id,
    pr.product_name,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium,
    ROUND(COALESCE(SUM(cl.claim_amount), 0), 2) AS total_claims,
    ROUND(COALESCE(SUM(cl.claim_amount), 0) * 100.0 / SUM(pm.premium_amount), 2) AS claim_ratio_pct
FROM products pr
JOIN policies p ON pr.product_id = p.product_id
JOIN premiums pm ON p.policy_id = pm.policy_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
GROUP BY pr.product_id, pr.product_name
HAVING COALESCE(SUM(cl.claim_amount), 0) * 100.0 / SUM(pm.premium_amount) > 60
ORDER BY claim_ratio_pct DESC;

-- Task 2.5: Policies without claims
SELECT
    p.policy_id,
    CONCAT('XXXX-XXXX-', SUBSTRING(p.policy_number, -4)) AS masked_policy_number,
    c.full_name,
    pr.product_name,
    p.status
FROM policies p
JOIN customers c ON p.customer_id = c.customer_id
JOIN products pr ON p.product_id = pr.product_id
LEFT JOIN claims cl ON p.policy_id = cl.policy_id
WHERE cl.claim_id IS NULL
ORDER BY p.policy_id;

-- Task 2.6: Average premium by age band
WITH customer_ages AS (
    SELECT
        customer_id,
        FLOOR(DATEDIFF(CURDATE(), date_of_birth) / 365.25) AS age
    FROM customers
)
SELECT
    CASE
        WHEN ca.age < 30 THEN '18-29 (Young Adult)'
        WHEN ca.age BETWEEN 30 AND 44 THEN '30-44 (Adult)'
        WHEN ca.age BETWEEN 45 AND 59 THEN '45-59 (Middle Age)'
        ELSE '60+ (Senior)'
    END AS age_band,
    COUNT(DISTINCT p.policy_id) AS policies_count,
    ROUND(AVG(pm.premium_amount), 2) AS avg_premium
FROM customer_ages ca
JOIN policies p ON ca.customer_id = p.customer_id
JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY age_band
ORDER BY age_band;

-- Task 2.7: Monthly new policies
SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(policy_id) AS new_policies
FROM policies
GROUP BY policy_month
ORDER BY policy_month;

-- Task 2.8: Top-5 agents by premium
SELECT
    a.agent_id,
    a.agent_name,
    a.region,
    COUNT(p.policy_id) AS policies_sold,
    ROUND(SUM(pm.premium_amount), 2) AS total_premium
FROM agents a
JOIN policies p ON a.agent_id = p.agent_id
JOIN premiums pm ON p.policy_id = pm.policy_id
GROUP BY a.agent_id, a.agent_name, a.region
ORDER BY total_premium DESC
LIMIT 5;

-- Task 4: CROSS JOIN example (all product and region combinations)
SELECT
    pr.product_name,
    r.region
FROM products pr
CROSS JOIN (SELECT DISTINCT region FROM agents) r
ORDER BY pr.product_name, r.region;
