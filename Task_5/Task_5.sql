USE task_test;

-- 1. Выборка id и имен клиентов в верхнем и нижнем регистрах.
-- а) Верхний регистр
SELECT id, UPPER(name) AS name_upper
FROM clients;

-- б) Нижний регистр
SELECT id, LOWER(name) AS name_lower
FROM clients;

-- 2. Объединение фамилии и имени + маскировка телефона
SELECT
    CONCAT(lastname, ' ', name) AS full_name,
    CONCAT(
            LEFT(phone, 3),
            REPEAT('*', LENGTH(phone) - 4),
            RIGHT(phone, 1)
    ) AS phone_number
FROM clients;

-- 3. Клиенты с фамилиями, содержащими tt, ss, ll (сокращенное имя)
SELECT
    CONCAT(LEFT(name, 1), '. ', lastname) AS short_name
FROM clients
WHERE lastname LIKE '%tt%'
   OR lastname LIKE '%ss%'
   OR lastname LIKE '%ll%';

-- 4. Поиск по телефонным номерам. Вариант 1.
-- а) Начинаются на 586
SELECT *
FROM clients
WHERE phone LIKE '586%';

-- б) Содержат 657
SELECT *
FROM clients
WHERE phone LIKE '%657%';

-- в) Заканчиваются на 707
SELECT *
FROM clients
WHERE phone LIKE '%707';

-- Поиск по телефонным номерам. Вариант 2.
-- а) Начинаются на 586
SELECT *
FROM clients
WHERE phone REGEXP '^586';

-- б) Содержат 657
SELECT *
FROM clients
WHERE phone REGEXP '657';

-- в) Заканчиваются на 707
SELECT *
FROM clients
WHERE phone REGEXP '707$';

-- Поиск по телефонным номерам. Вариант 3.
-- а) Начинаются на 586
SELECT *
FROM clients
WHERE LEFT(phone, 3) = '586';

-- б) Содержат 657
SELECT *
FROM clients
WHERE LOCATE('657', phone) > 0;

-- в) Заканчиваются на 707
SELECT *
FROM clients
WHERE RIGHT(phone, 3) = '707';