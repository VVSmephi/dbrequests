-- Задача 5: Автомобили с низкой средней позицией (> 3.0) и статистика класса
WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(*) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
class_metrics AS (
    SELECT
        cs.car_class,
        SUM(cs.race_count) AS total_races,
        SUM(CASE WHEN cs.average_position >= 3.0 THEN 1 ELSE 0 END) AS low_position_count
    FROM car_stats cs
    GROUP BY cs.car_class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country,
    cm.total_races,
    cm.low_position_count
FROM car_stats cs
JOIN class_metrics cm ON cs.car_class = cm.car_class
JOIN Classes cl ON cs.car_class = cl.class
WHERE cs.average_position > 3.0
ORDER BY cm.low_position_count DESC;
