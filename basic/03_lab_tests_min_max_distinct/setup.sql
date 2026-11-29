DROP TABLE IF EXISTS lab_tests;

CREATE TABLE lab_tests (
    test_id               SERIAL PRIMARY KEY,
    patient_code          VARCHAR(20) NOT NULL,
    branch_city           VARCHAR(40) NOT NULL, 
    panel_name            VARCHAR(50) NOT NULL,
    test_status           VARCHAR(20) NOT NULL, -- 'completed', 'processing', 'cancelled'  
    price_inr             NUMERIC(8, 2) NOT NULL, 
    turnaround_hours      NUMERIC(5, 1),      -- NULL if not yet completed or cancelled
    sample_collected_date DATE NOT NULL
);

INSERT INTO lab_tests (
  patient_code, branch_city, panel_name, test_status,
  price_inr, turnaround_hours, sample_collected_date
) VALUES 
    ('PAT-501', 'Bengaluru', 'Complete Blood Count', 'completed', 450.00, 6.5, '2026-11-10'),
    ('PAT-502', 'Bengaluru', 'Lipid Profile', 'completed', 850.00, 14.0, '2026-11-10'),
    ('PAT-503', 'Bengaluru', 'Complete Blood Count', 'completed', 450.00, 8.0, '2026-11-11'),
    ('PAT-504', 'Bengaluru', 'Thyroid Panel', 'completed', 700.00, 18.5, '2026-11-12'),
    ('PAT-505', 'Bengaluru', 'Thyroid Panel', 'processing', 700.00, NULL, '2026-11-13'),
    ('PAT-506', 'Chennai', 'Lipid Profile', 'completed', 900.00, 12.0, '2026-11-10'),
    ('PAT-507', 'Chennai', 'HbA1c Diabetes', 'completed', 600.00,  9.5, '2026-11-11'),
    ('PAT-508', 'Chennai', 'HbA1c Diabetes', 'cancelled', 600.00, NULL, '2026-11-11'),
    ('PAT-509', 'Chennai', 'Complete Blood Count', 'completed', 480.00,  5.0, '2026-11-12'),
    ('PAT-510', 'Mumbai', 'Lipid Profile', 'completed', 950.00, 16.0, '2026-11-10'),
    ('PAT-511', 'Mumbai', 'Thyroid Panel', 'completed', 750.00, 22.0, '2026-11-12'),
    ('PAT-512', 'Mumbai', 'Thyroid Panel', 'completed', 750.00, 15.5, '2026-11-14'),
    ('PAT-513', 'Hyderabad', 'HbA1c Diabetes', 'completed', 620.00, 11.0, '2026-11-13'),
    ('PAT-514', 'Hyderabad', 'Complete Blood Count', 'completed', 460.00, 7.0, '2026-11-15'),
    ('PAT-515', 'Delhi', 'Lipid Profile', 'completed', 920.00, 13.5, '2026-11-14');