
-- Тестовое задание по вакансии разработчик-аналитик

-- Задача 1: Создать и заполнить данными таблицы

-- 1.1 Создание таблицы PATIENTS (Пациенты)
CREATE TABLE IF NOT EXISTS PATIENTS (
    PATIENTS_ID INTEGER PRIMARY KEY,        -- Код пациента
    NOM VARCHAR(100) NOT NULL,              -- Фамилия
    PRENOM VARCHAR(100) NOT NULL,           -- Имя  
    PATRONYME VARCHAR(100),                 -- Отчество
    POL VARCHAR(1) CHECK (POL IN ('0', '1')), -- Пол: 0-М, 1-Ж
    NE_LE DATETIME,                         -- Дата рождения
    GOD_ROGDEN VARCHAR(4)                   -- Год рождения
);

-- 1.2 Создание таблицы MEDECINS_ID (Врачи)
CREATE TABLE IF NOT EXISTS MEDECINS_ID (
    MEDECINS_ID INTEGER PRIMARY KEY,        -- Код врача
    NOM VARCHAR(100) NOT NULL,              -- Фамилия
    PRENOM VARCHAR(100) NOT NULL,           -- Имя Отчество
    SPECIALISATION VARCHAR(200) NOT NULL    -- Специализация врача
);

-- 1.3 Создание таблицы PL_CABINETS (Кабинеты)
CREATE TABLE IF NOT EXISTS PL_CABINETS (
    PL_CABINETS_ID INTEGER PRIMARY KEY,     -- Код кабинета    
    NAME VARCHAR(200) NOT NULL              -- Название кабинета
);

-- 1.4 Создание таблицы PLANNING (Расписание)
CREATE TABLE IF NOT EXISTS PLANNING (
    PLANNING_ID INTEGER PRIMARY KEY,        -- Код записи
    PATIENTS_ID INTEGER NOT NULL,           -- Код пациента
    HEURE DATETIME NOT NULL,                -- Начало приема
    DUREE INTEGER NOT NULL,                 -- Длительность приема, минут
    MEDECINS_ID INTEGER NOT NULL,           -- Код врача 
    PL_CABINETS_ID INTEGER NOT NULL,        -- Код каибнета
    FOREIGN KEY (PATIENTS_ID) REFERENCES PATIENTS(PATIENTS_ID),         -- внешний ключ, ссылающийся на ключ таблицы Пациенты
    FOREIGN KEY (MEDECINS_ID) REFERENCES MEDECINS_ID(MEDECINS_ID),      -- внешний ключ, ссылающийся на ключ таблицы Врачи
    FOREIGN KEY (PL_CABINETS_ID) REFERENCES PL_CABINETS(PL_CABINETS_ID) -- внешний ключ, ссылающийся на ключ таблицы Кабинеты
);

--Возможно стоить изменить некоторые типы данных для оптимизации хранения.

-- 1.5 Заполнение таблицы PATIENTS
INSERT INTO PATIENTS (PATIENTS_ID, NOM, PRENOM, PATRONYME, POL, NE_LE, GOD_ROGDEN) VALUES
(1, 'Иванов', 'Иван', 'Иванович', '0', '1990-03-15', '1990'),
(2, 'Петрова', 'Мария', 'Сергеевна', '1', '1991-01-20', '1991'),
(3, 'Сидоров', 'Петр', 'Николаевич', '0', '1985-07-12', '1985'),
(4, 'Козлова', 'Анна', 'Дмитриевна', '1', '1990-12-05', '1990'),
(5, 'Смирнов', 'Александр', 'Владимирович', '0', '1988-09-30', '1988'),
(6, 'Волкова', 'Елена', 'Андреевна', '1', '1991-01-15', '1991'),
(7, 'Попов', 'Дмитрий', 'Сергеевич', '0', '1990-06-25', '1990'),
(8, 'Лебедева', 'Ольга', 'Михайловна', '1', '1990-08-10', '1990'),
(9, 'Новиков', 'Михаил', 'Алексеевич', '0', '1990-11-02', '1990'),
(10, 'Морозова', 'Светлана', 'Игоревна', '1', '1990-04-18', '1990'),
(11, 'Кузнецов', 'Андрей', 'Петрович', '0', '1990-01-25', '1990'),
(12, 'Соколова', 'Татьяна', 'Николаевна', '1', '1990-02-28', '1990'),
-- Добавим дубликаты для задачи 6 (однофамильцы)
(13, 'Иванов', 'Иван', 'Иванович', '0', '1990-03-15', '1990'),
(14, 'Иванов', 'Иван', 'Иванович', '0', '1990-03-15', '1990'),
(15, 'Иванов', 'Иван', 'Иванович', '0', '1990-03-15', '1990'),
(16, 'Петрова', 'Мария', 'Сергеевна', '1', '1991-01-20', '1991'),
(17, 'Петрова', 'Мария', 'Сергеевна', '1', '1991-01-20', '1991'),
(18, 'Петрова', 'Мария', 'Сергеевна', '1', '1991-01-20', '1991');

-- 1.6 Заполнение таблицы MEDECINS_ID
INSERT INTO MEDECINS_ID (MEDECINS_ID, NOM, PRENOM, SPECIALISATION) VALUES
(1, 'Васильев', 'Сергей Петрович', 'Терапевт'),
(2, 'Николаева', 'Татьяна Александровна', 'Кардиолог'),
(3, 'Федоров', 'Андрей Михайлович', 'Хирург'),
(4, 'Соколова', 'Ирина Владимировна', 'Невролог'),
(5, 'Орлов', 'Владимир Сергеевич', 'Офтальмолог');

-- 1.7 Заполнение таблицы PL_CABINETS
INSERT INTO PL_CABINETS (PL_CABINETS_ID, NAME) VALUES
(1, 'Кабинет терапевта №1'),
(2, 'Кабинет кардиолога'),
(3, 'Операционная №1'),
(4, 'Кабинет невролога'),
(5, 'Кабинет офтальмолога');

-- 1.8 Заполнение таблицы PLANNING 
INSERT INTO PLANNING (PLANNING_ID, PATIENTS_ID, HEURE, DUREE, MEDECINS_ID, PL_CABINETS_ID) VALUES
(1, 1, '2025-08-08 09:00:00', 30, 1, 1),
(2, 2, '2025-08-08 09:30:00', 45, 2, 2),
(3, 3, '2025-08-08 10:00:00', 60, 3, 3),
(4, 4, '2025-08-08 10:30:00', 30, 4, 4),
(5, 5, '2025-08-08 11:00:00', 20, 5, 5),
(6, 6, '2025-08-08 11:30:00', 30, 1, 1),
(7, 7, '2025-08-08 12:00:00', 45, 2, 2),
(8, 8, '2025-08-08 14:00:00', 30, 1, 1),
(9, 9, '2025-08-08 14:30:00', 30, 4, 4),
(10, 10, '2025-08-08 15:00:00', 25, 5, 5),
(11, 11, '2025-08-08 15:30:00', 40, 3, 3),
(12, 12, '2025-08-08 16:00:00', 35, 2, 2);


-- Задача 2: Отобрать пациентов с датой рождения между 01.01.1990 и 01.02.1991

-- Вариант 1: Использование BETWEEN
SELECT NOM AS Фамилия, 
       PRENOM AS Имя, 
       PATRONYME AS Отчество, 
       CASE WHEN POL = '0' THEN 'Мужской' ELSE 'Женский' END AS Пол,
       NE_LE AS Дата_рождения
FROM PATIENTS 
WHERE NE_LE BETWEEN '1990-01-01' AND '1991-02-01'
  AND NE_LE IS NOT NULL
ORDER BY NE_LE;

-- Вариант 2: Использование операторов >= и <=
SELECT NOM AS Фамилия, 
       PRENOM AS Имя, 
       PATRONYME AS Отчество, 
       CASE WHEN POL = '0' THEN 'Мужской' ELSE 'Женский' END AS Пол,
       NE_LE AS Дата_рождения
FROM PATIENTS 
WHERE NE_LE >= '1990-01-01' 
  AND NE_LE <= '1991-02-01'
  AND NE_LE IS NOT NULL
ORDER BY NE_LE;

-- Задача 3: Список пациентов за сегодня с указанными данными и сортировкой

SELECT 
    c.NAME AS Название_кабинета,
    CONCAT(m.NOM, ' ', m.PRENOM) AS ФИО_врача,
    m.SPECIALISATION AS Специализация_врача,
    CONCAT(p.NOM, ' ', p.PRENOM, ' ', COALESCE(p.PATRONYME, '')) AS ФИО_пациента
FROM PLANNING pl
JOIN PATIENTS p ON pl.PATIENTS_ID = p.PATIENTS_ID
JOIN MEDECINS_ID m ON pl.MEDECINS_ID = m.MEDECINS_ID
JOIN PL_CABINETS c ON pl.PL_CABINETS_ID = c.PL_CABINETS_ID
WHERE DATE(pl.HEURE) = '2025-08-08'  -- сегодняшняя дата
ORDER BY c.NAME, m.NOM, m.PRENOM, m.SPECIALISATION, p.NOM, p.PRENOM, p.PATRONYME;

-- Задача 4: Вычислить вторую максимальную дату рождения

-- Вариант 1: Использование подзапроса с MAX
SELECT MAX(NE_LE) AS Вторая_максимальная_дата_рождения
FROM PATIENTS 
WHERE NE_LE < (SELECT MAX(NE_LE) FROM PATIENTS WHERE NE_LE IS NOT NULL)
  AND NE_LE IS NOT NULL;

-- Вариант 2: Использование DISTINCT и LIMIT с сортировкой
SELECT DISTINCT NE_LE AS Вторая_максимальная_дата_рождения
FROM PATIENTS 
WHERE NE_LE IS NOT NULL
ORDER BY NE_LE DESC
LIMIT 1 OFFSET 1;

-- Задача 5: Общая длительность приема и количество уникальных пациентов по врачам за месяц

SELECT 
    CONCAT(m.NOM, ' ', m.PRENOM) AS ФИО_врача,
    m.SPECIALISATION AS Специализация,
    ROUND(SUM(pl.DUREE) / 60.0, 2) AS Общая_длительность_часы,
    COUNT(DISTINCT pl.PATIENTS_ID) AS Количество_уникальных_пациентов
FROM PLANNING pl
JOIN MEDECINS_ID m ON pl.MEDECINS_ID = m.MEDECINS_ID
WHERE YEAR(pl.HEURE) = 2025 
  AND MONTH(pl.HEURE) = 8 
GROUP BY m.MEDECINS_ID, m.NOM, m.PRENOM, m.SPECIALISATION
ORDER BY Общая_длительность_часы DESC;

-- Задача 6: Пациенты с однофамильцами (количество от 3 до 5)


SELECT 
    p.NOM AS Фамилия,
    p.PRENOM AS Имя, 
    p.PATRONYME AS Отчество,
    p.NE_LE AS Дата_рождения,
    COUNT(*) AS Количество_однофамильцев
FROM PATIENTS p
WHERE p.NE_LE IS NOT NULL
GROUP BY p.NOM, p.PRENOM, p.PATRONYME, p.NE_LE
HAVING COUNT(*) > 2 AND COUNT(*) <= 5
ORDER BY Фамилия, Имя, Количество_однофамильцев DESC;

-- Задача 7: Запрос без прямого обращения к таблицам (использование VIEW)

-- 7.1 Создание представления
CREATE VIEW v_patient_appointments AS
SELECT 
    p.PATIENTS_ID,
    CONCAT(p.NOM, ' ', p.PRENOM, ' ', COALESCE(p.PATRONYME, '')) AS ФИО_пациента,
    CASE WHEN p.POL = '0' THEN 'Мужской' ELSE 'Женский' END AS Пол,
    p.NE_LE AS Дата_рождения,
    pl.HEURE AS Время_приема,
    pl.DUREE AS Длительность_минут,
    CONCAT(m.NOM, ' ', m.PRENOM) AS ФИО_врача,
    m.SPECIALISATION AS Специализация_врача,
    c.NAME AS Название_кабинета,
    DATE(pl.HEURE) AS Дата_приема
FROM PATIENTS p
JOIN PLANNING pl ON p.PATIENTS_ID = pl.PATIENTS_ID
JOIN MEDECINS_ID m ON pl.MEDECINS_ID = m.MEDECINS_ID
JOIN PL_CABINETS c ON pl.PL_CABINETS_ID = c.PL_CABINETS_ID;

-- 7.2 Использование представления (запрос без прямого обращения к таблицам)
SELECT 
    Название_кабинета,
    ФИО_врача,
    Специализация_врача,
    ФИО_пациента,
    Время_приема,
    Длительность_минут
FROM v_patient_appointments
WHERE Дата_приема = '2025-08-05'
ORDER BY Время_приема;

-- Задача 8: Запросы на обновление и удаление данных (30% от общего объема)

-- 8.1 Подсчет общего количества записей для определения 30%
SELECT 
    'PATIENTS' AS Таблица, 
    COUNT(*) AS Всего_записей,
    CEILING(COUNT(*) * 0.3) AS К_обновлению_30процентов
FROM PATIENTS
UNION ALL
SELECT 
    'PLANNING' AS Таблица, 
    COUNT(*) AS Всего_записей,
    CEILING(COUNT(*) * 0.3) AS К_удалению_30процентов
FROM PLANNING
UNION ALL
SELECT 
    'MEDECINS_ID' AS Таблица, 
    COUNT(*) AS Всего_записей,
    CEILING(COUNT(*) * 0.3) AS К_обновлению_30процентов
FROM MEDECINS_ID;

-- 8.2 Обновление данных (30% записей в таблице PATIENTS)
-- Обновляем поле GOD_ROGDEN для записей, где оно не соответствует году из NE_LE
UPDATE PATIENTS 
SET GOD_ROGDEN = YEAR(NE_LE)
WHERE PATIENTS_ID IN (
    SELECT * FROM (
        SELECT PATIENTS_ID 
        FROM PATIENTS 
        WHERE NE_LE IS NOT NULL
        ORDER BY PATIENTS_ID 
        LIMIT 6  -- 30% от 18 записей
    ) AS temp_table
);

-- 8.3 Обновление специализации врачей (30% записей)
UPDATE MEDECINS_ID 
SET SPECIALISATION = CONCAT(SPECIALISATION, ' (высшая категория)')
WHERE MEDECINS_ID IN (
    SELECT * FROM (
        SELECT MEDECINS_ID 
        FROM MEDECINS_ID 
        ORDER BY MEDECINS_ID 
        LIMIT 2  -- 30% от 5 записей = 1.5, округляем до 2
    ) AS temp_table
);

-- 8.4 Удаление данных (30% записей из PLANNING)
-- Сначала удаляем связанные записи, затем основные
DELETE FROM PLANNING 
WHERE PLANNING_ID IN (
    SELECT * FROM (
        SELECT PLANNING_ID 
        FROM PLANNING 
        ORDER BY PLANNING_ID DESC 
        LIMIT 4  -- 30% от 12 записей = 3.6, округляем до 4
    ) AS temp_table
);

-- 8.5 Альтернативный способ удаления с процентным соотношением
-- Удаление записей пациентов без активных записей в расписании
DELETE FROM PATIENTS 
WHERE PATIENTS_ID NOT IN (SELECT DISTINCT PATIENTS_ID FROM PLANNING)
  AND PATIENTS_ID > (SELECT COUNT(*) * 0.7 FROM PATIENTS);
