-- Planets table
CREATE TABLE planets (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    galaxy VARCHAR(100),
    is_destroyed BOOLEAN DEFAULT false
);

-- Characters table
CREATE TABLE characters (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    race VARCHAR(50),
    planet VARCHAR(50),
    ki INTEGER CHECK (ki >= 0),
    is_alive BOOLEAN DEFAULT true,
    planet_id INTEGER REFERENCES planets(id)
);

-- Techniques table
CREATE TABLE techniques (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    ki_cost INTEGER CHECK (ki_cost >= 0)
);

-- Many-to-many junction table
CREATE TABLE character_techniques (
    id SERIAL PRIMARY KEY,
    character_id INTEGER NOT NULL REFERENCES characters(id),
    technique_id INTEGER NOT NULL REFERENCES techniques(id),
    mastery_level INTEGER CHECK (mastery_level BETWEEN 1 AND 100),
    CONSTRAINT unique_character_technique
        UNIQUE (character_id, technique_id)
);