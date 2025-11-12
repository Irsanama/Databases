-- Использование базы данных
USE task_test;

-- 1. Подсчет клиентов
-- а) Общее количество записей (384)
SELECT COUNT(*) AS total_clients FROM clients;

-- б) Количество клиентов старше 1990 года рождения (338)
SELECT COUNT(*) AS clients_born_before_1990
FROM clients
WHERE YEAR(dbirth) < 1990;

-- в) Количество клиентов с именами Thomas (5), Barbara (2), Willie (1)
SELECT
    name,
    COUNT(*) AS count
FROM clients
WHERE name IN ('Thomas', 'Barbara', 'Willie')
GROUP BY name;

-- 2. Подсчет по годам рождения
-- а) По каждому году рождения
SELECT
    YEAR(dbirth) AS birth_year,
    COUNT(*) AS client_count
FROM clients
GROUP BY YEAR(dbirth)
ORDER BY birth_year;
/*
Результат:
1930,6
1931,1
1932,6
1933,4
1934,5
1935,9
1936,6
1937,7
1938,3
1939,5
1940,4
1941,7
1942,5
1943,5
1944,3
1945,5
1947,6
1948,4
1949,7
1950,3
1951,8
1952,5
1953,4
1954,5
1955,10
1956,5
1957,6
1958,5
1959,4
1960,2
1961,7
1962,5
1963,6
1964,5
1965,10
1966,4
1967,12
1968,10
1969,4
1970,6
1971,5
1972,12
1973,9
1974,5
1975,5
1976,5
1977,5
1978,4
1979,7
1980,3
1981,8
1982,9
1983,4
1984,4
1985,7
1986,7
1987,3
1988,6
1989,6
1990,2
1991,4
1992,5
1993,6
1994,2
1995,2
1996,10
1997,6
1998,5
1999,4
*/

-- б) По году рождения среди мужчин и женщин
SELECT
    YEAR(dbirth) AS birth_year,
    gender,
    COUNT(*) AS client_count
FROM clients
GROUP BY YEAR(dbirth), gender
ORDER BY birth_year, gender;
/*
 Результат:
 1930,M,5
1930,F,1
1931,M,1
1932,M,3
1932,F,3
1933,M,2
1933,F,2
1934,M,3
1934,F,2
1935,M,3
1935,F,6
1936,M,4
1936,F,2
1937,M,4
1937,F,3
1938,M,2
1938,F,1
1939,F,5
1940,M,3
1940,F,1
1941,M,3
1941,F,4
1942,M,3
1942,F,2
1943,M,4
1943,F,1
1944,M,3
1945,M,2
1945,F,3
1947,M,2
1947,F,4
1948,M,2
1948,F,2
1949,M,6
1949,F,1
1950,M,2
1950,F,1
1951,M,4
1951,F,4
1952,M,3
1952,F,2
1953,M,2
1953,F,2
1954,M,3
1954,F,2
1955,M,6
1955,F,4
1956,M,2
1956,F,3
1957,M,2
1957,F,4
1958,M,3
1958,F,2
1959,M,1
1959,F,3
1960,M,1
1960,F,1
1961,M,7
1962,M,2
1962,F,3
1963,M,5
1963,F,1
1964,M,5
1965,M,5
1965,F,5
1966,M,2
1966,F,2
1967,M,7
1967,F,5
1968,M,4
1968,F,6
1969,M,2
1969,F,2
1970,M,3
1970,F,3
1971,M,2
1971,F,3
1972,M,5
1972,F,7
1973,M,5
1973,F,4
1974,M,3
1974,F,2
1975,M,1
1975,F,4
1976,M,1
1976,F,4
1977,M,3
1977,F,2
1978,M,2
1978,F,2
1979,M,5
1979,F,2
1980,M,2
1980,F,1
1981,M,4
1981,F,4
1982,M,4
1982,F,5
1983,M,3
1983,F,1
1984,M,4
1985,M,4
1985,F,3
1986,M,5
1986,F,2
1987,M,2
1987,F,1
1988,M,4
1988,F,2
1989,M,2
1989,F,4
1990,F,2
1991,M,1
1991,F,3
1992,M,4
1992,F,1
1993,M,5
1993,F,1
1994,M,1
1994,F,1
1995,F,2
1996,M,7
1996,F,3
1997,M,4
1997,F,2
1998,M,2
1998,F,3
1999,M,1
1999,F,3
*/

-- 3. Количество клиентов по месяцам рождения
SELECT
    MONTHNAME(dbirth) AS birth_month,
    COUNT(*) AS client_count
FROM clients
GROUP BY MONTH(dbirth), MONTHNAME(dbirth)
ORDER BY MONTH(dbirth);
/*
Результат:
January,34
February,29
March,34
April,36
May,39
June,27
July,39
August,36
September,27
October,26
November,31
December,26
*/


-- 4. Статистика по возрасту
-- а) Средний возраст (59.9271)
SELECT
    AVG(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS average_age
FROM clients;

-- б) Минимальный возраст (26)
SELECT
    MIN(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS min_age
FROM clients;

-- в) Максимальный возраст (95)
SELECT
    MAX(TIMESTAMPDIFF(YEAR, dbirth, CURDATE())) AS max_age
FROM clients;

-- 5. Уникальные имена по десятилетиям
-- 1960-1969
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1960 AND 1969
ORDER BY name;
/*
Результат:
Ahti
Alan
Alec
Amos
Amy
Arthur
Barbara
Bennie
Betty
Beverly
Bryan
Carrie
Cheryl
Christopher
Clark
Clinton
David
Donna
Douglas
Elidia
Elizabeth
Enid
Ethel
Francine
Irene
Jeff
Jeffrey
Jim
John
Jonas
Joseph
Juri
Kenneth
Kevin
Kristel
Kurt
Lewis
Linda
Loretta
Michael
Michelle
Nicholas
Olive
Phyllis
Ronald
Rosemary
Ruth
Sharon
Sirje
Sten
Steven
Susan
Terry
Thomas
Walter
*/


-- 1970-1979
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1970 AND 1979
ORDER BY name;
/*
Результат:
Allison
Anne
Austin
Brandon
Carol
Charles
Christine
Christopher
Clarissa
Cora
Corinna
Daniel
Dennis
Devin
Dianne
Eddie
Erica
Ester
Ethel
Inge
Jan
Janet
Janice
Jean
Jeffrey
Jennifer
Jessica
Jesus
Kaarel
Kaja
Karen
Kati
Kellie
Kelly
Krista
Lawrence
Marcus
Mari
Maria
Mart
Michael
Micheal
Nancy
Nicholas
Patrick
Peep
Priit
Randy
Rick
Ricky
Robert
Ruby
Scott
Shirley
Siret
Tammy
Tara
Terry
Tom
Whitney
*/

-- 1980-1989
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1980 AND 1989
ORDER BY name;
/*
Результат:
Alan
Arthur
Beverly
Brandi
Carly
Charles
Chase
Cindy
David
Dawn
Donna
Douglas
Eric
Frank
Glenda
Guillermo
Humberto
Irving
Janet
Jason
Jennifer
Jerry
Jesus
Joan
Jodie
John
Kimberly
Korey
Linda
Lucile
Lupe
Mary
Michael
Miranda
Ray
Raymond
Renae
Richard
Rick
Robert
Ronald
Rosemary
Sam
Samuel
Sandra
Stephen
Steven
Thomas
Tom
Tomasa
Willie
Zenaida
*/

-- 1990-1999
SELECT DISTINCT name
FROM clients
WHERE YEAR(dbirth) BETWEEN 1990 AND 1999
ORDER BY name;
/*
Результат:
Alphonso
Anthony
Betsy
Booker
Brandy
Carl
Christian
Christine
Clarice
Connie
Curtis
Deborah
Edward
Elise
Elsie
Emily
Evelyn
Fred
George
Goldie
James
Janet
Jeffrey
Jodie
John
Jonathan
Jose
Keith
Laura
Lowell
Marie
Merlin
Morgan
Peggy
Penny
Rae
Raymond
Reina
Richard
Robert
Salvatore
Sherrie
Stephen
Tom
*/

-- 6. Количество мужчин и женщин по десятилетиям
SELECT
    CONCAT(FLOOR(YEAR(dbirth)/10)*10, '-', FLOOR(YEAR(dbirth)/10)*10+9) AS decade,
    gender,
    COUNT(*) AS count
FROM clients
WHERE YEAR(dbirth) BETWEEN 1940 AND 1979
GROUP BY CONCAT(FLOOR(YEAR(dbirth)/10)*10, '-', FLOOR(YEAR(dbirth)/10)*10+9), gender
ORDER BY decade, gender;
/*
Результат:
1940-1949,M,28
1940-1949,F,18
1950-1959,M,28
1950-1959,F,27
1960-1969,M,40
1960-1969,F,25
1970-1979,M,30
1970-1979,F,33
*/