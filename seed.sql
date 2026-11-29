INSERT INTO planets (name, galaxy, is_destroyed)
VALUES
    ('Earth', 'Milky Way', false),
    ('Vegeta', 'Milky Way', true),
    ('Namek', 'Milky Way', true),
    ('Unknown', NULL, false);

CREATE TEMP TABLE character_import (
    name VARCHAR(100),
    race VARCHAR(50),
    planet VARCHAR(50),
    ki INTEGER,
    is_alive BOOLEAN
);

COPY character_import
FROM '/app/dbz_data.csv'
DELIMITER ',' CSV HEADER;

INSERT INTO characters (name, race, ki, is_alive, planet_id)
SELECT c.name, c.race, c.ki, c.is_alive, p.id
FROM character_import c
JOIN planets p ON c.planet = p.name;

INSERT INTO characters (name, race, ki, planet_id)
SELECT 'Trunks', 'Half-Saiyan', 5500, id
FROM planets
WHERE name = 'Earth'
ON CONFLICT (name) DO NOTHING;

INSERT INTO techniques (name, description, ki_cost)
VALUES
    ('Kamehameha', 'Energy beam attack', 500),
    ('Final Flash', 'Powerful energy beam', 2000),
    ('Spirit Bomb', 'Collective energy attack', 5000),
    ('Special beam cannon', 'Piercing energy attack', 1500),
    ('Destructo disc', 'Razor-sharp energy disc', 750);

INSERT INTO character_techniques
    (character_id, technique_id, mastery_level)
SELECT c.id, t.id, v.mastery
FROM (
    VALUES
        ('Goku', 'Kamehameha', 100),
        ('Goku', 'Spirit Bomb', 95),
        ('Vegeta', 'Final Flash', 100),
        ('Piccolo', 'Special beam cannon', 100),
        ('Gohan', 'Kamehameha', 90),
        ('Krillin', 'Destructo disc', 100),
        ('Krillin', 'Kamehameha', 85)
) AS v(character_name, technique_name, mastery)
JOIN characters c ON c.name = v.character_name
JOIN techniques t ON t.name = v.technique_name;

DROP TABLE character_import;