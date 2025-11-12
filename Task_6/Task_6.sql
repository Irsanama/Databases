USE task_test;

-- 1. Выборка года рождения для каждого клиента
SELECT
    id,
    name,
    lastname,
    YEAR(dbirth) AS birth_year
FROM clients;

-- 2. Вычисление текущего возраста клиентов
-- а) Полных лет относительно сегодняшней даты
SELECT
    id,
    name,
    lastname,
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, CURDATE()) AS current_age_full_years
FROM clients;

-- б) Лет до конца текущего года
SELECT
    id,
    name,
    lastname,
    dbirth,
    (YEAR(CURDATE()) - YEAR(dbirth)) -
    CASE
        WHEN DATE_FORMAT(dbirth, '%m-%d') > DATE_FORMAT(CURDATE(), '%m-%d') THEN 1
        ELSE 0
        END AS age_at_end_of_year
FROM clients;

-- 3. Подсчет полных лет на конкретные даты
-- а) На 8 декабря 1992 года
SELECT
    id,
    name,
    lastname,
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, '1992-12-08') AS age_on_1992_12_08
FROM clients;

-- б) На 15 июля 2024 года
SELECT
    id,
    name,
    lastname,
    dbirth,
    TIMESTAMPDIFF(YEAR, dbirth, '2024-07-15') AS age_on_2024_07_15
FROM clients;

-- 4. Поиск клиентов с предстоящими днями рождения
-- а) В ближайшую неделю
SELECT
    id,
    name,
    lastname,
    dbirth,
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) AS next_birthday
FROM clients
WHERE
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY);

-- б) В ближайшие две недели
SELECT
    id,
    name,
    lastname,
    dbirth,
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) AS next_birthday
FROM clients
WHERE
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 14 DAY);

-- в) До конца текущего месяца
SELECT
    id,
    name,
    lastname,
    dbirth,
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) AS next_birthday
FROM clients
WHERE
    DATE_ADD(
            DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))),
            INTERVAL
            CASE
                WHEN DATE(CONCAT(YEAR(CURDATE()), '-', MONTH(dbirth), '-', DAY(dbirth))) < CURDATE()
                    THEN 1
                ELSE 0
                END YEAR
    ) BETWEEN CURDATE() AND LAST_DAY(CURDATE());