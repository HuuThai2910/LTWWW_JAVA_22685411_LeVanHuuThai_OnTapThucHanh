INSERT INTO companies (name, address, phone)
VALUES
    ('TechNova Inc.', '123 Innovation St, New York, NY', '111-222-3333'),
    ('GreenField Ltd.', '45 Green Ave, Austin, TX', '222-333-4444'),
    ('Skyline Solutions', '89 Cloud Rd, San Francisco, CA', '333-444-5555'),
    ('Oceanic Systems', '12 Wave Blvd, Miami, FL', '444-555-6666'),
    ('NextGen Software', '77 Future Dr, Seattle, WA', '555-666-7777');
INSERT INTO employees (first_name, last_name, gender, dob, email, phone, company_id)
VALUES
    ('John', 'Doe', 0, '1990-05-10', 'john.doe@example.com', '123-456-7890', 1),
    ('Jane', 'Smith', 1, '1985-08-15', 'jane.smith@example.com', '234-567-8901', 1),
    ('Michael', 'Johnson', 0, '1988-11-20', 'michael.johnson@example.com', '345-678-9012', 2),
    ('Emily', 'Davis', 1, '1992-02-25', 'emily.davis@example.com', '456-789-0123', 2),
    ('Chris', 'Wilson', 0, '1994-06-30', 'chris.wilson@example.com', '567-890-1234', 4);
