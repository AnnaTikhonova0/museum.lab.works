SELECT 
    v.name AS "Посетитель",
    v.language_code AS "Язык",
    d.device_type AS "Тип устройства",
    d.serial_number AS "Серийный номер"
FROM museum.visitors AS v
INNER JOIN museum.devices AS d ON v.id_device = d.id_device;

SELECT 
    v.name AS "Посетитель",
    q.title AS "Квест",
    qp.passing_date AS "Дата прохождения"
FROM museum.visitors AS v
INNER JOIN museum.quest_passing AS qp ON v.id_visitor = qp.id_visitor
INNER JOIN museum.quests AS q ON qp.id_quest = q.id_quest
ORDER BY qp.passing_date;

SELECT 
    v.name AS "Посетитель",
    v.language_code AS "Язык",
    d.device_type AS "Тип устройства"
FROM museum.visitors AS v
LEFT JOIN museum.devices AS d ON v.id_device = d.id_device;

SELECT 
    v.name AS "Посетитель без устройства"
FROM museum.visitors AS v
LEFT JOIN museum.devices AS d ON v.id_device = d.id_device
WHERE d.id_device IS NULL;

SELECT 
    name AS "Посетитель",
    id_visitor AS "ID"
FROM museum.visitors
WHERE id_visitor > (SELECT AVG(id_visitor) FROM museum.visitors);

SELECT 
    name AS "Посетитель",
    language_code AS "Код языка"
FROM museum.visitors
WHERE language_code IN (SELECT code FROM museum.languages);

SELECT 
    v.name AS "Посетитель"
FROM museum.visitors AS v
WHERE EXISTS (
    SELECT 1 
    FROM museum.quest_passing AS qp 
    WHERE qp.id_visitor = v.id_visitor
);

SELECT 
    v.name AS "Посетитель",
    (SELECT d.device_type 
     FROM museum.devices AS d 
     WHERE d.id_device = v.id_device) AS "Устройство"
FROM museum.visitors AS v;

SELECT 
    v.name AS "Посетитель",
    q.title AS "Квест",
    qp.passing_date AS "Дата прохождения",
    d.device_type AS "Устройство"
FROM museum.quest_passing AS qp
INNER JOIN museum.visitors AS v ON qp.id_visitor = v.id_visitor
INNER JOIN museum.quests AS q ON qp.id_quest = q.id_quest
LEFT JOIN museum.devices AS d ON v.id_device = d.id_device
WHERE q.title = 'Тайна старого замка'
ORDER BY qp.passing_date DESC;