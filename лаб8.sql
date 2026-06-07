SELECT * FROM museum.visitors WHERE id_visitor = 1;

UPDATE museum.visitors
SET name = 'Иван Сергеевич Иванов'
WHERE id_visitor = 1;

SELECT * FROM museum.visitors WHERE id_visitor = 1;

SELECT id_device FROM museum.visitors WHERE id_visitor = 2;

UPDATE museum.visitors
SET id_device = id_device + 1
WHERE id_visitor = 2
RETURNING id_visitor, name, id_device AS "Новый ID устройства";

SELECT title, description FROM museum.quests WHERE id_quest = 1;

UPDATE museum.quests
SET title = 'Тайны древнего замка',
    description = 'Исследуйте заброшенный замок, найдите 5 секретных комнат'
WHERE id_quest = 1
RETURNING id_quest, title, description;

SELECT * FROM museum.devices WHERE device_type = 'планшет';

UPDATE museum.devices
SET status = 'обслуживание'
WHERE device_type = 'планшет'
RETURNING id_device, device_type, status;

SELECT * FROM museum.languages WHERE code = 'ES';

DELETE FROM museum.languages
WHERE code = 'ES'
RETURNING *;

SELECT * FROM museum.digital_twins WHERE content_type = 'аудиогид';

DELETE FROM museum.digital_twins
WHERE content_type = 'аудиогид'
RETURNING id_twin, content_type, file_link;

DELETE FROM museum.languages WHERE code = 'RU';

SELECT * FROM museum.digital_twins WHERE id_exhibit = 1;

DELETE FROM museum.digital_twins
WHERE id_exhibit = 1
RETURNING *;

DELETE FROM museum.exhibits
WHERE id_exhibit = 1
RETURNING *;

TRUNCATE TABLE museum.quest_passing;

SELECT * FROM museum.quest_passing;

INSERT INTO museum.quest_passing (id_visitor, id_quest, passing_date) VALUES
    (1, 1, NOW())
    RETURNING *;

SELECT * FROM museum.quest_passing;