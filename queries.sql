-- Character planets
SELECT characters.name AS character_name,
       planets.name AS planet_name
FROM characters
JOIN planets
ON characters.planet_id = planets.id;

-- Character techniques
SELECT characters.name AS character_name,
       techniques.name AS technique_name,
       character_techniques.mastery_level
FROM characters
JOIN character_techniques
ON characters.id = character_techniques.character_id
JOIN techniques
ON character_techniques.technique_id = techniques.id;