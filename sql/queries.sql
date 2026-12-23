-- 01. What are the overall appointment attendance and no-show rates?
-- Business objective: Measure the hospital's overall appointment performance
SELECT
    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'No' THEN 1
    END) AS attended_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'No' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS attendance_rate,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

select * FROM appointments;

-- 02. What are the monthly appointment volumes and no-show rates?
-- Business objective: Identify monthly demand patterns and changes in missed appointments.
SELECT
    DATE_TRUNC('month', appointment_day)::DATE AS appointment_month,

    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
GROUP BY DATE_TRUNC('month', appointment_day)
ORDER BY appointment_month;

-- 03. Which age groups have higher no-show rates?
-- Business objective: Identify age segments that may need additional appointment engagement.

WITH age_summary AS (
    SELECT
        CASE
            WHEN age BETWEEN 0 AND 17 THEN 'Children'
            WHEN age BETWEEN 18 AND 29 THEN 'Young Adults'
            WHEN age BETWEEN 30 AND 44 THEN 'Adults'
            WHEN age BETWEEN 45 AND 59 THEN 'Middle-aged'
            WHEN age >= 60 THEN 'Seniors'
            ELSE 'Unknown'
        END AS age_group,

        COUNT(*) AS total_appointments,

        COUNT(CASE
            WHEN no_show = 'Yes' THEN 1
        END) AS missed_appointments,

        ROUND(
            COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
            / COUNT(*), 2
        ) AS no_show_rate

    FROM appointments
    GROUP BY 1
)

SELECT *
FROM age_summary
ORDER BY
    CASE age_group
        WHEN 'Children' THEN 1
        WHEN 'Young Adults' THEN 2
        WHEN 'Adults' THEN 3
        WHEN 'Middle-aged' THEN 4
        WHEN 'Seniors' THEN 5
        ELSE 6
    END;


-- 04. How do repeat patients compare with one-time patients in attendance behaviour?
-- Business objective: Compare appointment attendance between patients who have attended the hospital once and those with multiple appointments.
WITH patient_frequency AS (
    SELECT
        patient_id,
        COUNT(*) AS total_appointments
    FROM appointments
    GROUP BY patient_id
),

patient_segments AS (
    SELECT
        a.patient_id,
        a.no_show,
        CASE
            WHEN pf.total_appointments = 1 THEN 'One-time Patient'
            ELSE 'Repeat Patient'
        END AS patient_type
    FROM appointments a
    JOIN patient_frequency pf
        ON a.patient_id = pf.patient_id
)

SELECT
    patient_type,
    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'No' THEN 1
    END) AS attended_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM patient_segments
GROUP BY patient_type
ORDER BY patient_type;

-- 05. How does appointment lead time relate to no-show rates?
-- Business objective: Understand whether appointments scheduled further in advance are associated with higher missed-appointment rates.
WITH lead_time_summary AS (
    SELECT
        CASE
            WHEN lead_time_days = 0 THEN 'Same Day'
            WHEN lead_time_days BETWEEN 1 AND 7 THEN '1-7 Days'
            WHEN lead_time_days BETWEEN 8 AND 30 THEN '8-30 Days'
            WHEN lead_time_days BETWEEN 31 AND 60 THEN '31-60 Days'
            WHEN lead_time_days > 60 THEN 'More than 60 Days'
        END AS lead_time_group,

        COUNT(*) AS total_appointments,

        COUNT(CASE
            WHEN no_show = 'Yes' THEN 1
        END) AS missed_appointments,

        ROUND(
            COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
            / COUNT(*), 2
        ) AS no_show_rate

    FROM appointments
    WHERE invalid_lead_time = 0
    GROUP BY 1
)

SELECT *
FROM lead_time_summary
ORDER BY
    CASE lead_time_group
        WHEN 'Same Day' THEN 1
        WHEN '1-7 Days' THEN 2
        WHEN '8-30 Days' THEN 3
        WHEN '31-60 Days' THEN 4
        WHEN 'More than 60 Days' THEN 5
    END;	

-- 06. Which weekdays have the highest appointment volumes and missed appointments?
-- Business objective: Identify weekday demand and attendance patterns to support scheduling decisions.	
SELECT
    TO_CHAR(appointment_day, 'FMDay') AS appointment_weekday,

    EXTRACT(ISODOW FROM appointment_day) AS weekday_number,

    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
GROUP BY
    EXTRACT(ISODOW FROM appointment_day),
    TO_CHAR(appointment_day, 'FMDay')
ORDER BY weekday_number;

-- 07. Is there an association between SMS reminders and appointment attendance?
-- Business objective: Compare attendance among patients who received SMS reminders and those who did not.
SELECT
    CASE
        WHEN sms_received = 1 THEN 'SMS Received'
        ELSE 'No SMS Received'
    END AS sms_status,

    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'No' THEN 1
    END) AS attended_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
GROUP BY sms_received
ORDER BY sms_received;

-- 08. Which patient segments have higher no-show rates despite receiving SMS reminders?
-- Business objective: Identify age segments where no-show rates remain high among SMS recipients.
SELECT
    CASE
        WHEN age BETWEEN 0 AND 17 THEN 'Children'
        WHEN age BETWEEN 18 AND 29 THEN 'Young Adults'
        WHEN age BETWEEN 30 AND 44 THEN 'Adults'
        WHEN age BETWEEN 45 AND 59 THEN 'Middle-aged'
        WHEN age >= 60 THEN 'Seniors'
        ELSE 'Unknown'
    END AS age_group,

    COUNT(*) AS total_sms_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
WHERE sms_received = 1
GROUP BY age_group
ORDER BY no_show_rate DESC;


-- 09. Which neighbourhoods have the highest appointment volumes and no-show rates?
-- Business objective: Identify neighbourhoods with significant appointment demand and comparatively high missed-appointment rates.

SELECT
    neighbourhood,

    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
GROUP BY neighbourhood
HAVING COUNT(*) >= 100
ORDER BY no_show_rate DESC;

-- 10. Which combinations of age group, lead time, and SMS status are associated with higher no-show rates?
-- Business objective: Identify combinations of patient age segments, booking lead times, and SMS status with comparatively high missed-appointment rates.

SELECT
    CASE
        WHEN age BETWEEN 0 AND 17 THEN 'Children'
        WHEN age BETWEEN 18 AND 29 THEN 'Young Adults'
        WHEN age BETWEEN 30 AND 44 THEN 'Adults'
        WHEN age BETWEEN 45 AND 59 THEN 'Middle-aged'
        WHEN age >= 60 THEN 'Seniors'
        ELSE 'Unknown'
    END AS age_group,

    CASE
        WHEN lead_time_days = 0 THEN 'Same Day'
        WHEN lead_time_days BETWEEN 1 AND 7 THEN '1-7 Days'
        WHEN lead_time_days BETWEEN 8 AND 30 THEN '8-30 Days'
        WHEN lead_time_days BETWEEN 31 AND 60 THEN '31-60 Days'
        WHEN lead_time_days > 60 THEN 'More than 60 Days'
    END AS lead_time_group,

    CASE
        WHEN sms_received = 1 THEN 'SMS Received'
        ELSE 'No SMS Received'
    END AS sms_status,

    COUNT(*) AS total_appointments,

    COUNT(CASE
        WHEN no_show = 'Yes' THEN 1
    END) AS missed_appointments,

    ROUND(
        COUNT(CASE WHEN no_show = 'Yes' THEN 1 END) * 100.0
        / COUNT(*), 2
    ) AS no_show_rate

FROM appointments
WHERE invalid_lead_time = 0
GROUP BY age_group, lead_time_group, sms_status
HAVING COUNT(*) >= 30
ORDER BY no_show_rate DESC;
