DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id        SERIAL PRIMARY KEY,
    customer_code   VARCHAR(20) NOT NULL,
    city            VARCHAR(40) NOT NULL,
    channel         VARCHAR(20) NOT NULL, -- 'app', 'web', 'partner_api'
    order_status    VARCHAR(10) NOT NULL, -- 'delivered', 'cancelled', 'returned', 'pending'
    gross_amount    NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2),       -- NULL means no coupon applied
    paid_at         TIMESTAMP,            -- NULL means unpaid / COD uncollected
    order_date      DATE NOT NULL  
);

INSERT INTO orders (
    customer_code, city, channel, order_status,
    gross_amount, discount_amount, paid_at, order_date
) VALUES 
    ('CUST-101', 'Bengaluru', 'app', 'delivered', 1450.00, 150.00, '2026-10-01 10:15:00', '2026-10-01'),
    ('CUST-102', 'Mumbai', 'web', 'delivered', 2200.00, NULL, '2026-10-01 14:20:00', '2026-10-01'),
    ('CUST-103', 'Bengaluru', 'app', 'cancelled', 890.00, 50.00, NULL, '2026-10-02'),
    ('CUST-104', 'Chennai',   'partner_api', 'delivered', 3100.00, 300.00, '2026-10-03 09:05:00', '2026-10-03'),
    ('CUST-105', 'Delhi',     'app', 'pending', 640.00, NULL, NULL, '2026-10-04'),
    ('CUST-106', 'Bengaluru', 'web', 'delivered', 499.00, 0.00, '2026-10-05 18:45:00', '2026-10-05'),
    ('CUST-107', 'Mumbai',    'app', 'returned', 1750.00, 200.00, '2026-10-06 11:30:00', '2026-10-06'),
    ('CUST-108', 'Hyderabad', 'app', 'delivered', 1299.00, NULL, '2026-10-07 20:10:00', '2026-10-07'),
    ('CUST-109', 'Bengaluru', 'app', 'delivered', 1299.00, 100.00, '2026-10-08 12:00:00', '2026-10-08'),
    ('CUST-110', 'Pune',      'web', 'delivered', 950.00, NULL, NULL, '2026-10-09'),
    ('TEST-001', 'Bengaluru', 'app', 'delivered', 5000.00, 500.00, '2026-10-10 08:00:00', '2026-10-10'),
    ('CUST-111', 'Chennai',   'app', 'delivered', 1850.00, NULL, '2026-10-11 16:40:00', '2026-10-11'),
    ('CUST-112', 'Mumbai',    'partner_api', 'delivered', 2600.00, 250.00, '2026-10-12 19:25:00', '2026-10-12'),
    ('CUST-113', 'Bengaluru', 'web', 'delivered', 780.00, NULL, '2026-10-13 13:15:00', '2026-10-13'),
    ('CUST-114', 'Delhi',     'app', 'delivered', 1500.00, 150.00, '2026-10-15 21:00:00', '2026-10-15');