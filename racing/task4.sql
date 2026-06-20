-- Задача 4: Автомобили лучше средней позиции своего класса (в классе >= 2 авто)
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
class_avg AS (
    SELECT
        car_class,
        AVG(average_position) AS class_average
    FROM car_stats
    GROUP BY car_class
    HAVING COUNT(*) >= 2
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
JOIN class_avg ca ON cs.car_class = ca.car_class
JOIN Classes cl ON cs.car_class = cl.class
WHERE cs.average_position < ca.class_average
ORDER BY cs.car_class, cs.average_position;
