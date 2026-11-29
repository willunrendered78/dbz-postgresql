CREATE TABLE characters (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    race VARCHAR(50),
    planet VARCHAR(50),
    ki INTEGER CHECK (ki >= 0),
    is_alive BOOLEAN DEFAULT true
);