CREATE SCHEMA IF NOT EXISTS museum;

CREATE TABLE museum.languages (
    code CHAR(2) PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE museum.devices (
    id_device INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    device_type VARCHAR(50) NOT NULL,
    serial_number VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE museum.halls (
    id_hall INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE museum.quests (
    id_quest INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    title VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE museum.visitors (
    id_visitor INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name VARCHAR(50) NOT NULL,
    language_code CHAR(2) NULL,
    id_device INT NULL,
    CONSTRAINT fk_visitors_language FOREIGN KEY (language_code)
        REFERENCES museum.languages(code) ON DELETE SET NULL,
    CONSTRAINT fk_visitors_device FOREIGN KEY (id_device)
        REFERENCES museum.devices(id_device) ON DELETE SET NULL
);

CREATE TABLE museum.exhibits (
    id_exhibit INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    id_hall INT NULL,
    CONSTRAINT fk_exhibits_hall FOREIGN KEY (id_hall)
        REFERENCES museum.halls(id_hall) ON DELETE SET NULL
);

CREATE TABLE museum.digital_twins (
    id_twin INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    content_type VARCHAR(50) NOT NULL,
    file_link VARCHAR(500) NOT NULL,
    id_exhibit INT NULL,
    language_code CHAR(2) NULL,
    CONSTRAINT fk_twins_exhibit FOREIGN KEY (id_exhibit)
        REFERENCES museum.exhibits(id_exhibit) ON DELETE CASCADE,
    CONSTRAINT fk_twins_language FOREIGN KEY (language_code)
        REFERENCES museum.languages(code) ON DELETE SET NULL
);

CREATE TABLE museum.quest_passing (
    id_visitor INT NOT NULL,
    id_quest INT NOT NULL,
    passing_date TIMESTAMPTZ NOT NULL,
    answers TEXT,
    CONSTRAINT pk_quest_passing PRIMARY KEY (id_visitor, id_quest, passing_date),
    CONSTRAINT fk_passing_visitor FOREIGN KEY (id_visitor)
        REFERENCES museum.visitors(id_visitor) ON DELETE CASCADE,
    CONSTRAINT fk_passing_quest FOREIGN KEY (id_quest)
        REFERENCES museum.quests(id_quest) ON DELETE CASCADE
);

CREATE TABLE museum.content_log (
    id_log INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    id_visitor INT NOT NULL,
    id_twin INT NOT NULL,
    view_time TIMESTAMPTZ NOT NULL,
    CONSTRAINT fk_log_visitor FOREIGN KEY (id_visitor)
        REFERENCES museum.visitors(id_visitor) ON DELETE CASCADE,
    CONSTRAINT fk_log_twin FOREIGN KEY (id_twin)
        REFERENCES museum.digital_twins(id_twin) ON DELETE CASCADE
);

ALTER TABLE museum.visitors ADD COLUMN registration_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE museum.visitors ADD CONSTRAINT chk_visitors_name CHECK (LENGTH(name) > 0);
ALTER TABLE museum.visitors DROP COLUMN registration_date;

SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'museum' 
ORDER BY table_name;