USE task_stats_test;

-- 1. Сумма хитов и загрузок по каждому дню
SELECT `date`, SUM(hits) AS total_hits, SUM(loads) AS total_loads
FROM `stats`
GROUP BY `date`;

-- 2. Сумма хитов и загрузок по каждой стране
SELECT country, SUM(hits) AS total_hits, SUM(loads) AS total_loads
FROM `stats`
GROUP BY country;

-- 3. Сумма хитов и загрузок по каждому дню и стране
SELECT `date`, country, SUM(hits) AS total_hits, SUM(loads) AS total_loads
FROM `stats`
GROUP BY `date`, country;

-- 4. Среднее значение хитов по дням
SELECT `date`, AVG(hits) AS avg_hits
FROM `stats`
GROUP BY `date`;

-- 5. Среднее значение хитов по странам
SELECT country, AVG(hits) AS avg_hits
FROM `stats`
GROUP BY country;

-- 6. Среднее значение загрузок по дням
SELECT `date`, AVG(loads) AS avg_loads
FROM `stats`
GROUP BY `date`;

-- 7. Среднее значение загрузок по странам
SELECT country, AVG(loads) AS avg_loads
FROM `stats`
GROUP BY country;

-- 8. Максимальное и минимальное значение загрузок по дням
SELECT `date`, MAX(loads) AS max_loads, MIN(loads) AS min_loads
FROM `stats`
GROUP BY `date`;

-- 9. Максимальное и минимальное значение загрузок по странам
SELECT country, MAX(loads) AS max_loads, MIN(loads) AS min_loads
FROM `stats`
GROUP BY country;

-- 10. Конверсия (загрузки/хиты) по каждому дню
SELECT
    `date`,
    CASE
        WHEN SUM(hits) = 0 THEN 0
        ELSE SUM(loads) / SUM(hits)
        END AS conversion
FROM `stats`
GROUP BY `date`;

-- 11. День с максимальной конверсией
SELECT
    `date`,
    CASE
        WHEN SUM(hits) = 0 THEN 0
        ELSE SUM(loads) / SUM(hits)
        END AS conversion
FROM `stats`
GROUP BY `date`
ORDER BY conversion DESC
LIMIT 1;

-- 12. Топ-5 стран с максимальной конверсией
SELECT
    country,
    CASE
        WHEN SUM(hits) = 0 THEN 0
        ELSE SUM(loads) / SUM(hits)
        END AS conversion
FROM `stats`
GROUP BY country
ORDER BY conversion DESC
LIMIT 5;