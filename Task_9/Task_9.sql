USE task_8_students;

-- 1. Создаем копию таблицы расписания с добавлением времени
CREATE TABLE IF NOT EXISTS subject_schedules_detailed (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    subject_id INT UNSIGNED NOT NULL,
    date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    classroom VARCHAR(20) DEFAULT NULL,
    PRIMARY KEY (id),
    KEY idx_schedule_date (date),
    KEY idx_schedule_subject (subject_id)
);

-- 2. Заполняем таблицу временем занятий, учитывая возможные окна
INSERT INTO subject_schedules_detailed (subject_id, date, start_time, end_time, classroom)
SELECT
    ss.subject_id,
    ss.date,
    CASE
        -- Распределяем занятия по времени с учетом окон
        WHEN (ss.id % 5) = 0 THEN '08:30:00'
        WHEN (ss.id % 5) = 1 THEN '10:10:00'
        WHEN (ss.id % 5) = 2 THEN '11:50:00'
        WHEN (ss.id % 5) = 3 THEN '13:50:00'
        WHEN (ss.id % 5) = 4 THEN '15:30:00'
        END as start_time,
    CASE
        WHEN (ss.id % 5) = 0 THEN '10:00:00'
        WHEN (ss.id % 5) = 1 THEN '11:40:00'
        WHEN (ss.id % 5) = 2 THEN '13:20:00'
        WHEN (ss.id % 5) = 3 THEN '15:20:00'
        WHEN (ss.id % 5) = 4 THEN '17:00:00'
        END as end_time,
    CONCAT('Ауд.', FLOOR(1 + RAND() * 30)) as classroom
FROM subject_schedules ss
WHERE ss.date BETWEEN '2016-09-02' AND '2016-10-13';

-- 3. Создаем общее расписание занятий
CREATE VIEW general_schedule AS
SELECT
    ssd.date,
    ssd.start_time,
    ssd.end_time,
    s.name as subject_name,
    ssd.classroom,
    TIMEDIFF(ssd.end_time, ssd.start_time) as duration
FROM subject_schedules_detailed ssd
         JOIN subjects s ON ssd.subject_id = s.id
ORDER BY ssd.date, ssd.start_time;

-- 4. Создаем индивидуальное расписание для каждого студента
CREATE VIEW student_schedule AS
SELECT
    st.id as student_id,
    st.firstname,
    st.lastname,
    ssd.date,
    ssd.start_time,
    ssd.end_time,
    s.name as subject_name,
    ssd.classroom
FROM students st
         CROSS JOIN subject_schedules_detailed ssd
         JOIN subjects s ON ssd.subject_id = s.id
ORDER BY st.lastname, st.firstname, ssd.date, ssd.start_time;

-- 5. Создаем представления для быстрого выполнения запросов из предыдущего задания

-- Представление для средних оценок студентов по предметам
CREATE VIEW student_subject_averages AS
SELECT
    s.firstname,
    s.lastname,
    sub.name AS subject_name,
    ROUND(AVG(sm.mark), 2) AS average_mark,
    COUNT(sm.mark) AS marks_count
FROM students s
         CROSS JOIN subjects sub
         LEFT JOIN student_marks sm ON s.id = sm.student_id AND sub.id = sm.subject_id
GROUP BY s.id, sub.id;

-- Представление для статистики оценок по студентам
CREATE VIEW student_marks_statistics AS
SELECT
    s.firstname,
    s.lastname,
    sm.mark,
    COUNT(*) AS count_marks
FROM students s
         JOIN student_marks sm ON s.id = sm.student_id
GROUP BY s.id, sm.mark;

-- Представление для рейтинга студентов по успеваемости
CREATE VIEW student_rating AS
SELECT
    s.firstname,
    s.lastname,
    ROUND(AVG(sm.mark), 2) AS avg_mark,
    COUNT(sm.mark) AS total_marks
FROM students s
         JOIN student_marks sm ON s.id = sm.student_id
GROUP BY s.id
ORDER BY avg_mark DESC;

-- Представление для рейтинга предметов по сложности
CREATE VIEW subject_difficulty AS
SELECT
    sub.name,
    ROUND(AVG(sm.mark), 2) AS avg_mark,
    COUNT(sm.mark) AS total_marks
FROM subjects sub
         JOIN student_marks sm ON sub.id = sm.subject_id
GROUP BY sub.id
ORDER BY avg_mark DESC;

-- Представление для посещаемости студентов
CREATE VIEW student_attendance AS
SELECT
    s.firstname,
    s.lastname,
    sub.name AS subject_name,
    COUNT(*) AS total_classes,
    SUM(CASE WHEN sp.present = TRUE THEN 1 ELSE 0 END) AS attended,
    ROUND(SUM(CASE WHEN sp.present = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percent
FROM students s
         CROSS JOIN subjects sub
         LEFT JOIN student_presents sp ON s.id = sp.student_id AND sub.id = sp.subject_id
WHERE sp.date IS NOT NULL
GROUP BY s.id, sub.id;

-- 6. Примеры выборок из представлений с условиями, группировками и сортировками

-- Пример 1: Общее расписание на конкретную дату
SELECT
    date,
    start_time,
    end_time,
    subject_name,
    classroom
FROM general_schedule
WHERE date = '2016-09-12'
ORDER BY start_time;

-- Пример 2: Расписание конкретного студента на неделю
SELECT
    date,
    start_time,
    end_time,
    subject_name,
    classroom
FROM student_schedule
WHERE student_id = 1
  AND date BETWEEN '2016-09-12' AND '2016-09-18'
ORDER BY date, start_time;

-- Пример 3: Студенты с средним баллом выше 4.0
SELECT
    firstname,
    lastname,
    subject_name,
    average_mark
FROM student_subject_averages
WHERE average_mark > 4.0
ORDER BY average_mark DESC, lastname;

-- Пример 4: Статистика оценок для конкретного студента
SELECT
    mark,
    count_marks
FROM student_marks_statistics
WHERE firstname = 'Иван' AND lastname = 'Петров'
ORDER BY mark DESC;

-- Пример 5: Топ-3 самых успевающих студентов
SELECT
    firstname,
    lastname,
    avg_mark
FROM student_rating
LIMIT 3;

-- Пример 6: Самые сложные предметы (средний балл ниже 3.5)
SELECT
    name,
    avg_mark
FROM subject_difficulty
WHERE avg_mark < 3.5
ORDER BY avg_mark ASC;

-- Пример 7: Посещаемость студентов по конкретному предмету
SELECT
    firstname,
    lastname,
    attendance_percent
FROM student_attendance
WHERE subject_name = 'Биология'
ORDER BY attendance_percent DESC;

-- Пример 8: Занятия в определенное время
SELECT
    date,
    subject_name,
    classroom
FROM general_schedule
WHERE start_time BETWEEN '10:00:00' AND '12:00:00'
  AND date BETWEEN '2016-09-01' AND '2016-09-30'
ORDER BY date, start_time;

-- Пример 9: Группировка по аудиториям
SELECT
    classroom,
    COUNT(*) as total_lessons,
    GROUP_CONCAT(DISTINCT subject_name) as subjects
FROM general_schedule
WHERE date BETWEEN '2016-09-01' AND '2016-09-07'
GROUP BY classroom
ORDER BY total_lessons DESC;

-- Пример 10: Самые загруженные дни
SELECT
    date,
    COUNT(*) as lessons_count,
    MIN(start_time) as first_lesson,
    MAX(end_time) as last_lesson
FROM general_schedule
GROUP BY date
HAVING lessons_count >= 3
ORDER BY lessons_count DESC, date;