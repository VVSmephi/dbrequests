-- Задача 3: Классы с наименьшей средней позицией и все автомобили из них
WITH class_stats AS (
    SELECT
        c.class AS car_class,
        AVG(r.position) AS class_avg_position,
        COUNT(r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
),
min_class AS (
    SELECT MIN(class_avg_position) AS min_avg
    FROM class_stats
),
car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(*) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
)
SELECT
    cs.car_name,
    cs.car_class,
    cs.average_position,
    cs.race_count,
    cl.country AS car_country,
    cls.total_races
FROM car_stats cs
JOIN Classes cl ON cs.car_class = cl.class
JOIN class_stats cls ON cs.car_class = cls.car_class
WHERE cls.class_avg_position = (SELECT min_avg FROM min_class);
