SELECT current_database();

CREATE TABLE appointments (
    patient_id VARCHAR(30),
    appointment_id BIGINT PRIMARY KEY,
    gender VARCHAR(10),
    scheduled_day TIMESTAMPTZ,
    appointment_day TIMESTAMPTZ,
    age NUMERIC(5,1),
    neighbourhood VARCHAR(100),
    scholarship SMALLINT,
    hipertension SMALLINT,
    diabetes SMALLINT,
    alcoholism SMALLINT,
    handcap SMALLINT,
    sms_received SMALLINT,
    no_show VARCHAR(5),
    lead_time_days INTEGER,
    invalid_lead_time SMALLINT
);
-- import cleaned csv data 
-- run this query to see the table
SELECT * FROM appointments;

-- no. of records
SELECT COUNT(*)
FROM appointments;

-- Missing age values
SELECT COUNT(*)
FROM appointments
WHERE age IS NULL;

SELECT *
FROM appointments
WHERE appointment_id = 5775010;
