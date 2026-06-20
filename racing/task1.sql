-- Задача 1: Автомобили с наименьшей средней позицией в каждом классе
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
class_min AS (
    SELECT car_class, MIN(average_position) AS min_avg
    FROM car_stats
    GROUP BY car_class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count
FROM car_stats cs
JOIN class_min cm ON cs.car_class = cm.car_class
    AND cs.average_position = cm.min_avg
ORDER BY cs.average_position;
