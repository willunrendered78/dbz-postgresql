-- Retrieve all characters
SELECT * FROM characters;

-- Filter by race
SELECT * FROM characters WHERE race = 'Saiyan';

-- Sort by power level
SELECT name, ki FROM characters ORDER BY ki DESC;

-- Count characters
SELECT COUNT(*) FROM characters;

-- Average power level
SELECT AVG(ki) FROM characters;

-- Count characters by race
SELECT race, COUNT(*) FROM characters GROUP BY race;

-- Top three strongest living characters
SELECT name, ki
FROM characters
WHERE is_alive = true
ORDER BY ki DESC
LIMIT 3;