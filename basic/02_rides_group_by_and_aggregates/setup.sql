DROP TABLE IF EXISTS trips;

CREATE TABLE trips (
   trip_id          SERIAL PRIMARY KEY,
   city             VARCHAR(40) NOT NULL,
   vehicle_type     VARCHAR(20) NOT NULL, -- 'auto', 'cab_mini', 'cab_sedan'
   trip_status      VARCHAR(20) NOT NULL, -- 'completed', 'cancelled_rider', 'cancelled_driver'
   distance_km      NUMERIC(6, 2),        -- NULL if cancelled before pickup/trip
   fare_inr         NUMERIC(8, 2) NOT NULL, 
   tip_inr          NUMERIC(8, 2),        -- NULL if no tip given 
   trip_date        DATE NOT NULL  
);

INSERT INTO trips (
    city, vehicle_type, trip_status,
    distance_km, fare_inr, tip_inr, trip_date
) VALUES
    ('Bengaluru', 'auto', 'completed', 4.50, 85.00, 10.00, '2026-11-01'),
    ('Bengaluru', 'auto', 'completed', 8.20, 142.00, NULL, '2026-11-01'),
    ('Bengaluru', 'auto', 'cancelled_driver', NULL, 0.00, NULL, '2026-11-02'),
    ('Bengaluru', 'cab_mini', 'completed', 12.40, 265.00, 20.00, '2026-11-02'),
    ('Bengaluru', 'cab_mini', 'completed', 6.00, 148.00, 0.00, '2026-11-03'),
    ('Bengaluru', 'cab_mini', 'cancelled_rider',  NULL, 0.00,  NULL, '2026-11-03'),
    ('Chennai', 'auto', 'completed', 3.80,  72.00,  NULL, '2026-11-01'),
    ('Chennai', 'auto', 'completed', 9.10, 155.00, 15.00, '2026-11-02'),
    ('Chennai', 'auto',  'completed', 5.40,  98.00,  NULL, '2026-11-04'),
    ('Chennai', 'cab_sedan', 'completed', 18.00, 410.00, 50.00, '2026-11-02'),
    ('Chennai', 'cab_sedan', 'completed', 14.20, 330.00, NULL, '2026-11-05'),
    ('Mumbai', 'auto', 'completed', 2.90,  64.00,  NULL, '2026-11-01'),
    ('Mumbai', 'auto', 'completed', 6.70, 118.00, 10.00, '2026-11-03'),
    ('Mumbai', 'cab_mini', 'completed', 10.50, 235.00, NULL, '2026-11-04'),
    ('Mumbai', 'cab_sedan', 'cancelled_driver', NULL, 0.00, NULL, '2026-11-05');