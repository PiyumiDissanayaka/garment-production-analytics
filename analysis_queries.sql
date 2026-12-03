show databases;
create database garment_production_db;
USE garment_production_db;




SELECT COUNT(*) AS total_records
FROM garment_productivity;
SELECT *
FROM garment_productivity
LIMIT 10;
SELECT
    department,
    COUNT(*) AS total_records
FROM garment_productivity
GROUP BY department;
SELECT
    COUNT(*) AS missing_wip_values
FROM garment_productivity
WHERE wip IS NULL;

SELECT
    COUNT(*) AS missing_wip_values
FROM garment_productivity
WHERE wip IS NULL;

DESCRIBE garment_productivity;

SELECT
    COUNT(*) AS total_records,
    ROUND(AVG(actual_productivity) * 100, 2)
        AS average_productivity_percentage,
    ROUND(AVG(targeted_productivity) * 100, 2)
        AS average_target_percentage
FROM garment_productivity;

SELECT
    department,
    COUNT(*) AS total_records,
    ROUND(AVG(actual_productivity) * 100, 2)
        AS average_productivity,
    ROUND(AVG(targeted_productivity) * 100, 2)
        AS average_target
FROM garment_productivity
GROUP BY department
ORDER BY average_productivity DESC;

SELECT
    COUNT(*) AS total_records,

    SUM(
        CASE
            WHEN actual_productivity >= targeted_productivity
            THEN 1 ELSE 0
        END
    ) AS target_achieved,

    SUM(
        CASE
            WHEN actual_productivity < targeted_productivity
            THEN 1 ELSE 0
        END
    ) AS target_not_achieved

FROM garment_productivity;

SELECT
    ROUND(
        SUM(
            CASE
                WHEN actual_productivity >= targeted_productivity
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS target_achievement_percentage
FROM garment_productivity;

SELECT
    date,
    ROUND(AVG(actual_productivity) * 100, 2)
        AS average_productivity,
    ROUND(AVG(targeted_productivity) * 100, 2)
        AS average_target
FROM garment_productivity
GROUP BY date
ORDER BY date;

SELECT
    date,
    ROUND(AVG(actual_productivity) * 100, 2)
        AS average_productivity,
    ROUND(AVG(targeted_productivity) * 100, 2)
        AS average_target
FROM garment_productivity
GROUP BY date
ORDER BY date;


SELECT
    department,
    ROUND(AVG(over_time), 2) AS average_overtime,
    MAX(over_time) AS maximum_overtime,
    MIN(over_time) AS minimum_overtime
FROM garment_productivity
GROUP BY department;
