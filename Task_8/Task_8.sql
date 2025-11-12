USE task_8_students;

-- Упражнение 1

-- 1. Средний балл по каждому предмету для каждого студента
SELECT
    s.firstname,
    s.lastname,
    sub.name AS subject,
    ROUND(AVG(sm.mark), 2) AS average_mark
FROM students s
         CROSS JOIN subjects sub
         LEFT JOIN student_marks sm ON s.id = sm.student_id AND sub.id = sm.subject_id
GROUP BY s.id, sub.id
ORDER BY s.lastname, s.firstname, sub.name;

-- 2. Количество оценок по каждому студенту
SELECT
    s.firstname,
    s.lastname,
    sm.mark,
    COUNT(*) AS count_marks
FROM students s
         JOIN student_marks sm ON s.id = sm.student_id
GROUP BY s.id, sm.mark
ORDER BY s.lastname, s.firstname, sm.mark DESC;

-- 3. Самый успевающий студент
SELECT
    s.firstname,
    s.lastname,
    ROUND(AVG(sm.mark), 2) AS avg_mark
FROM students s
         JOIN student_marks sm ON s.id = sm.student_id
GROUP BY s.id
ORDER BY avg_mark DESC
LIMIT 1;

-- Самый неуспевающий студент
SELECT
    s.firstname,
    s.lastname,
    ROUND(AVG(sm.mark), 2) AS avg_mark
FROM students s
         JOIN student_marks sm ON s.id = sm.student_id
GROUP BY s.id
ORDER BY avg_mark ASC
LIMIT 1;

-- 4. Дисциплина с самым высоким средним баллом (легче всего дается)
SELECT
    sub.name,
    ROUND(AVG(sm.mark), 2) AS avg_mark
FROM subjects sub
         JOIN student_marks sm ON sub.id = sm.subject_id
GROUP BY sub.id
ORDER BY avg_mark DESC
LIMIT 1;

-- 5. Расписание предметов на каждый день
SELECT
    ss.date,
    GROUP_CONCAT(DISTINCT sub.name ORDER BY sub.name SEPARATOR ', ') AS subjects
FROM subject_schedules ss
         JOIN subjects sub ON ss.subject_id = sub.id
GROUP BY ss.date
ORDER BY ss.date;


-- Упражнение 2

-- 1. Создаем таблицу посещаемости
CREATE TABLE IF NOT EXISTS student_presents (
                                                id INT UNSIGNED NOT NULL AUTO_INCREMENT,
                                                student_id INT UNSIGNED NOT NULL,
                                                subject_id INT UNSIGNED NOT NULL,
                                                date DATE NOT NULL,
                                                present BOOLEAN NOT NULL DEFAULT TRUE,
                                                PRIMARY KEY (id),
                                                FOREIGN KEY (student_id) REFERENCES students(id),
                                                FOREIGN KEY (subject_id) REFERENCES subjects(id),
                                                KEY idx_student_presents_date (date),
                                                KEY idx_student_presents_student_subject (student_id, subject_id)
);

-- 2. Заполняем таблицу посещаемости данными за 2 недели
INSERT INTO student_presents (student_id, subject_id, date, present)
SELECT
    s.id AS student_id,
    ss.subject_id,
    ss.date,
    CASE WHEN RAND() < 0.85 THEN TRUE ELSE FALSE END AS present
FROM students s
         CROSS JOIN (
    SELECT DISTINCT subject_id, date
    FROM subject_schedules
    WHERE date BETWEEN '2016-09-02' AND '2016-09-16'
) ss
ORDER BY ss.date, s.id;

-- 3. Отчет о посещаемости студентов по дисциплинам
SELECT
    s.firstname,
    s.lastname,
    sub.name AS subject,
    COUNT(*) AS total_classes,
    SUM(CASE WHEN sp.present = TRUE THEN 1 ELSE 0 END) AS attended,
    ROUND(SUM(CASE WHEN sp.present = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attendance_percent
FROM students s
         CROSS JOIN subjects sub
         LEFT JOIN student_presents sp ON s.id = sp.student_id AND sub.id = sp.subject_id
WHERE sp.date IS NOT NULL
GROUP BY s.id, sub.id
ORDER BY s.lastname, s.firstname, sub.name;
