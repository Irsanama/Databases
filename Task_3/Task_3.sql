USE task_test;

-- 1. Обновление дат рождения для конкретных клиентов
-- Предварительный поиск
SELECT id, name, lastname, dbirth FROM clients
WHERE (name = 'Gary' AND lastname = 'Harrison')
   OR (name = 'Michael' AND lastname = 'Atwood')
   OR (name = 'Amy' AND lastname = 'Majors')
   OR (name = 'Katherine' AND lastname = 'Smith');
-- Количество найденных записей: 4

-- Обновление с LIMIT
UPDATE clients SET dbirth = '1930-10-21'
WHERE name = 'Gary' AND lastname = 'Harrison' LIMIT 1;

UPDATE clients SET dbirth = '1934-04-12'
WHERE name = 'Michael' AND lastname = 'Atwood' LIMIT 1;

UPDATE clients SET dbirth = '1975-08-01'
WHERE name = 'Amy' AND lastname = 'Majors' LIMIT 1;

UPDATE clients SET dbirth = '1959-09-22'
WHERE name = 'Katherine' AND lastname = 'Smith' LIMIT 1;
-- Количество обновленных строк: 4


-- 2. Удаление номеров телефонов у клиентов с годом рождения ранее 1933
-- Предварительный поиск
SELECT id, name, lastname, dbirth, phone FROM clients
WHERE YEAR(dbirth) < 1933;
-- Количество найденных записей: 13

-- Обновление с LIMIT
UPDATE clients SET phone = NULL
WHERE YEAR(dbirth) < 1933 LIMIT 20;
-- Количество обновленных строк: 13


-- 3. Исправление данных клиента John Ohara
-- Предварительный поиск
SELECT id, name, lastname, gender FROM clients
WHERE name = 'John' AND lastname = 'Ohara';
-- Количество найденных записей: 1

-- Обновление с LIMIT
UPDATE clients SET name = 'Johanna', gender = 'F'
WHERE name = 'John' AND lastname = 'Ohara' LIMIT 1;
-- Количество обновленных строк: 1


-- 4. Замена номеров телефонов для конкретных клиентов
-- Предварительный поиск
SELECT id, name, lastname, phone FROM clients
WHERE (name = 'Humberto' AND lastname = 'Hoosier')
   OR (name = 'Irene' AND lastname = 'Schreiber')
   OR (name = 'Donna' AND lastname = 'Wallace');
-- Количество найденных записей: 3

-- Обновление с LIMIT
UPDATE clients SET phone = '1111111'
WHERE name = 'Humberto' AND lastname = 'Hoosier' LIMIT 1;

UPDATE clients SET phone = '2222222'
WHERE name = 'Irene' AND lastname = 'Schreiber' LIMIT 1;

UPDATE clients SET phone = '3333333'
WHERE name = 'Donna' AND lastname = 'Wallace' LIMIT 1;
-- Количество обновленных строк: 3


-- 5. Удаление клиентов с конкретными ID
-- Предварительный поиск
SELECT id, name, lastname FROM clients
WHERE id IN (215, 340, 449, 470, 607);
-- Количество найденных записей: 4 (ID 470 не существует)

-- Удаление с LIMIT
DELETE FROM clients WHERE id = 215 LIMIT 1;
DELETE FROM clients WHERE id = 340 LIMIT 1;
DELETE FROM clients WHERE id = 449 LIMIT 1;
DELETE FROM clients WHERE id = 607 LIMIT 1;
-- Количество удаленных строк: 4


-- 6. Удаление мужчин с датами рождения в указанных периодах
-- Предварительный поиск
SELECT id, name, lastname, dbirth, gender FROM clients
WHERE gender = 'M'
  AND ((dbirth BETWEEN '1941-01-01' AND '1941-04-30')
    OR (dbirth BETWEEN '1972-09-10' AND '1972-09-15'));
-- Количество найденных записей: 2

-- Удаление с LIMIT
DELETE FROM clients
WHERE gender = 'M'
  AND ((dbirth BETWEEN '1941-01-01' AND '1941-04-30')
    OR (dbirth BETWEEN '1972-09-10' AND '1972-09-15'))
LIMIT 5;
-- Количество удаленных строк: 2




-- 7. Дополнительные обновления данных (5 запросов)

USE media_db;
-- 1. Обновление рейтинга для песен
-- Предварительный поиск
SELECT COUNT(*) FROM media WHERE type = 'song' AND rating < 9.0;
-- Результат: 2 записи

-- Обновление с LIMIT
UPDATE media
SET rating = 9.0
WHERE type = 'song' AND rating < 9.0
LIMIT 2;
-- Количество обновленных строк: 2

-- 2. Обновление доступности для фильмов
-- Предварительный поиск
SELECT COUNT(*) FROM media WHERE type = 'movie' AND is_available = FALSE;
-- Результат: 1 запись

-- Обновление с LIMIT
UPDATE media
SET is_available = TRUE
WHERE type = 'movie' AND is_available = FALSE
LIMIT 1;
-- Количество обновленных строк: 1

-- 3. Обновление года выпуска для старых записей
-- Предварительный поиск
SELECT COUNT(*) FROM media WHERE release_year < 2021;
-- Результат: 2 записи

-- Обновление с LIMIT
UPDATE media
SET release_year = 2021
WHERE release_year < 2021
LIMIT 2;
-- Количество обновленных строк: 2

-- 4. Обновление metadata для книг
-- Предварительный поиск
SELECT COUNT(*) FROM media WHERE type = 'book';
-- Результат: 1 запись

-- Обновление с LIMIT
UPDATE media
SET metadata = JSON_SET(metadata, '$.publisher', 'test_123')
WHERE type = 'book'
LIMIT 1;
-- Количество обновленных строк: 1

-- 5. Обновление названий для коротких названий
-- Предварительный поиск
SELECT COUNT(*) FROM media WHERE LENGTH(title) < 4;
-- Результат: 2 записи

-- Обновление с LIMIT
UPDATE media
SET title = CONCAT(title, '_new')
WHERE LENGTH(title) < 4
LIMIT 2;
-- Количество обновленных строк: 2

-- Проверяем результатов
SELECT * FROM media;