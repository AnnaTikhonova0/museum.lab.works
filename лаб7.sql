INSERT INTO museum.languages (code, name) VALUES
    ('RU', 'Русский'),
    ('EN', 'Английский'),
    ('FR', 'Французский'),
    ('DE', 'Немецкий'),
    ('ES', 'Испанский');
INSERT INTO museum.devices (device_type, serial_number, status) VALUES
    ('планшет', '12345', 'свободно'),
    ('планшет', '54321', 'выдано'),
    ('смартфон', '23456', 'свободно'),
    ('планшет', '65432', 'ремонт'),
    ('смартфон', '78906', 'свободно');
INSERT INTO museum.halls (name, description) VALUES
    ('Зал интерактивных игр', 'VR-аттракционы, квесты, образовательные игры'),
    ('Зал 3D-голограмм', 'Проекты исторических событий'),
    ('Зал современного искусства', 'Картины, инсталляции'),
    ('Зал зеркал', 'Лабиринт из зеркал'),
    ('Зал графики и рисунка', 'Гравюры, карикатуры, плакаты');
INSERT INTO museum.quests (title, description) VALUES
    ('Тайна старого замка', 'Найдите спрятанные сокровища, следуя по карте'),
    ('Побег из комнаты', 'Решите головоломки и выберитесь из запертой комнаты'),
    ('Остров сокровищ', 'Найдите пиратский клад'),
    ('Лаборатория профессора', 'Проведите эксперименты'),
    ('Космическое путешествие', 'Ответьте на вопросы о планетах');
INSERT INTO museum.visitors (name, language_code, id_device) VALUES
    ('Иван Иванов', 'RU', 1),
    ('Анастасия Смирнова', 'RU', 3),
    ('John Smith', 'EN', NULL),
    ('Марк Денисов', 'RU', 2),
    ('Maria Garcia', 'ES', 5);
INSERT INTO museum.exhibits (name, description, id_hall) VALUES
    ('VR-путешествие в прошлое', 'Полное погружение с помощью VR-очков', 1),
    ('Голографический театр', '3D-спектакли по истории искусства', 2),
    ('Звуковая инсталляция', 'Композиция из городских шумов и музыки', 3),
    ('Зеркальный лабиринт', 'Лабиринт из зеркальных стен', 4),
    ('Рисунки карандашом', 'Эскизы известных художников к картинам', 5);
INSERT INTO museum.digital_twins (content_type, file_link, id_exhibit, language_code) VALUES
    ('3D-модель', '/models/vrrglasses.glb', 1, 'RU'),
    ('3D-модель', '/models/stories_en.glb', 1, 'EN'),
    ('аудиогид', '/audio/dddart.mp3', 2, 'RU'),
    ('аудиогид', '/audio/noisendmus.mp3', 3, 'RU'),
    ('3D-модель', '/models/mirr.glb', 4, 'RU'),
    ('аудиогид', '/audio/paintsketch.mp3', 5, 'RU');
INSERT INTO museum.quest_passing (id_visitor, id_quest, passing_date) VALUES
    (1, 1, '2026-05-15 14:30:00+03'),
    (1, 2, '2026-05-15 16:00:00+03'),
    (2, 3, '2026-05-16 11:00:00+03'),
    (3, 1, '2026-05-16 15:30:00+03'),
    (4, 4, '2026-05-17 12:00:00+03'),
    (5, 5, '2026-05-17 18:00:00+03')
    RETURNING id_visitor, id_quest, passing_date;
INSERT INTO museum.content_log (id_visitor, id_twin, view_time) VALUES
    (1, 1, '2026-05-15 14:35:00+03'),
    (1, 3, '2026-05-15 16:05:00+03'),
    (2, 4, '2026-05-16 11:05:00+03'),
    (3, 2, '2026-05-16 15:35:00+03'),
    (4, 5, '2026-05-17 12:05:00+03')
    RETURNING *;
SELECT * FROM museum.visitors;
SELECT name, language_code, id_device FROM museum.visitors;
SELECT * FROM museum.visitors WHERE id_visitor > 3;
SELECT * FROM museum.visitors WHERE name = 'Иван Иванов';
SELECT * FROM museum.visitors WHERE id_device IS NULL;
SELECT * FROM museum.visitors WHERE language_code = 'RU' AND id_visitor > 2;
SELECT * FROM museum.visitors WHERE id_visitor IN (1, 3, 5);
SELECT * FROM museum.exhibits WHERE description IS NULL;
SELECT id_visitor, id_quest, passing_date 
FROM museum.quest_passing 
ORDER BY passing_date DESC 
LIMIT 3;
SELECT 
    id_log AS "Номер лога",
    view_time AS "Время просмотра",
    id_twin * 2 AS "Удвоенный ID двойника"
FROM museum.content_log;
SELECT 
    CONCAT_WS(' ', name, language_code) AS "Имя и язык"
FROM museum.visitors;
SELECT * FROM museum.content_log WHERE id_twin > 3;
SELECT * FROM museum.visitors WHERE id_visitor IN (1, 2);
SELECT * FROM museum.visitors WHERE id_device IS NOT NULL;