--- Cityfurnish Analytics Intern Assignment ---
--- SQL Dialect : MYSQL 8.0.46 ---
--- These are the final analysis Queries for section A ---

SELECT version();

CREATE DATABASE cityfurnish_analytics;
USE cityfurnish_analytics;
SELECT database();


--- PART A1: Monthly rentals and revenue ---

WITH rental_monthly AS (
    SELECT
        DATE_FORMAT(start_date, '%Y-%m') AS month,
        COUNT(rental_id) AS new_rentals
    FROM rentals_data
    GROUP BY DATE_FORMAT(start_date, '%Y-%m')
),
revenue_monthly AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS month,
        SUM(amount) AS revenue_collected
    FROM payments_data
    WHERE status = 'success'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
),
all_months AS (
    SELECT month FROM rental_monthly
    UNION
    SELECT month FROM revenue_monthly)

SELECT
    a.month,
    COALESCE(r.new_rentals, 0) AS new_rentals,
    COALESCE(p.revenue_collected, 0) AS revenue_collected
FROM all_months a
LEFT JOIN rental_monthly r
    ON a.month = r.month
LEFT JOIN revenue_monthly p
    ON a.month = p.month
ORDER BY a.month;
 
--- PART A2: Customer cohort analysis ---

WITH customer_status AS (
    SELECT
        c.customer_id,
        c.signup_date,
        COUNT(r.rental_id) AS total_rentals,

        SUM(
            CASE
                WHEN r.status = 'closed'
                AND r.end_date IS NOT NULL
                AND r.end_date >= c.signup_date
                AND r.end_date <= DATE_ADD(c.signup_date, INTERVAL 3 MONTH)
                THEN 1
                ELSE 0
            END
        ) AS qualifying_rentals

FROM customers_data c
    LEFT JOIN rentals_data r
        ON c.customer_id = r.customer_id

GROUP BY c.customer_id, c.signup_date)

SELECT
    DATE_FORMAT(signup_date, '%Y-%m') AS signup_cohort,
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN total_rentals > 0
            AND total_rentals = qualifying_rentals
            THEN 1
            ELSE 0
        END
    ) AS customers_closed_all_within_3m,

    ROUND(100.0 * SUM(
            CASE
                WHEN total_rentals > 0
                AND total_rentals = qualifying_rentals
                THEN 1
                ELSE 0
            END) / COUNT(*),2
    ) AS percentage

FROM customer_status
GROUP BY DATE_FORMAT(signup_date, '%Y-%m')
ORDER BY signup_cohort;

--- PART A3(A): Payment success rate by channel ---

SELECT
    c.channel,
    COUNT(p.payment_id) AS total_payments,
    ROUND(
        AVG(CASE WHEN p.status = 'success' THEN 1 ELSE 0 END) * 100,
        2
    ) AS success_rate
FROM customers_data c
JOIN rentals_data r
    ON c.customer_id = r.customer_id
JOIN payments_data p
    ON r.rental_id = p.rental_id
GROUP BY c.channel
ORDER BY success_rate DESC;

--- PART A3(B): Average rental duration by channel ---

SELECT
    c.channel,
    ROUND(AVG(DATEDIFF(r.end_date, r.start_date)), 2) AS avg_rental_days
FROM customers_data c
JOIN rentals_data r
    ON c.customer_id = r.customer_id
WHERE r.status = 'closed'
GROUP BY c.channel
ORDER BY avg_rental_days DESC;