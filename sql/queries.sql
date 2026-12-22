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
