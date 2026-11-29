# Dragon Ball Z — PostgreSQL Relational Database

## Project Overview

A Dragon Ball Z-themed relational database built using PostgreSQL, Docker and SQL.

This project demonstrates foundational backend engineering and relational database concepts learned during the Code Platoon AI and Full Stack Software Engineering Bootcamp.

The database manages characters, planets, combat techniques and character-to-technique relationships using a normalized relational architecture.

## Technology Stack

- PostgreSQL 18.6
- Docker
- SQL
- Git and GitHub
- Visual Studio Code

## Project Structure

```text
dbz-postgresql/
├── Dockerfile
├── .dockerignore
├── .gitignore
├── .env
├── practice.sql
├── seed.sql
├── queries.sql
├── dbz_data.csv
└── README.md
```

The `.env` file is created locally and excluded from version control.

## Database Architecture

The database consists of four relational tables.

### Planets

| Column | Data Type | Constraint |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(100) | NOT NULL, UNIQUE |
| galaxy | VARCHAR(100) | |
| is_destroyed | BOOLEAN | DEFAULT false |

### Characters

| Column | Data Type | Constraint |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(100) | NOT NULL, UNIQUE |
| race | VARCHAR(50) | |
| ki | INTEGER | CHECK >= 0 |
| is_alive | BOOLEAN | DEFAULT true |
| planet_id | INTEGER | NOT NULL, Foreign Key |

### Techniques

| Column | Data Type | Constraint |
|---|---|---|
| id | SERIAL | Primary Key |
| name | VARCHAR(100) | NOT NULL, UNIQUE |
| description | TEXT | |
| ki_cost | INTEGER | CHECK >= 0 |

### Character Techniques

| Column | Data Type | Constraint |
|---|---|---|
| id | SERIAL | Primary Key |
| character_id | INTEGER | NOT NULL, Foreign Key |
| technique_id | INTEGER | NOT NULL, Foreign Key |
| mastery_level | INTEGER | CHECK BETWEEN 1 AND 100 |

A composite UNIQUE constraint prevents duplicate character-to-technique relationships.

## Entity Relationships

```text
planets
   |
   | One-to-Many
   |
characters
   |
   | One-to-Many
   |
character_techniques
   |
   | Many-to-One
   |
techniques
```

- One planet can be associated with multiple characters.
- One character can possess multiple techniques.
- One technique can be possessed by multiple characters.
- The character_techniques junction table establishes the many-to-many relationship.

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/willunrendered78/dbz-postgresql.git
cd dbz-postgresql
```

### 2. Create an environment file

Create a `.env` file in the project root:

```env
POSTGRES_USER=cp_user
POSTGRES_PASSWORD=password
POSTGRES_DB=cp_db
```

These credentials are intended for local development only. Never commit production credentials to GitHub.

### 3. Build the Docker image

```bash
docker build -t dbz-postgres-img .
```

### 4. Create a persistent Docker volume

```bash
docker volume create dbz_pgdata
```

### 5. Start the PostgreSQL container

```bash
docker run -d --rm \
  --env-file .env \
  -p 127.0.0.1:5433:5432 \
  -v dbz_pgdata:/var/lib/postgresql \
  --name dbz-postgres \
  dbz-postgres-img
```

### 6. Verify the container

```bash
docker ps
```

### 7. Connect to PostgreSQL

```bash
docker exec -it dbz-postgres psql -U cp_user -d cp_db
```

### 8. Initialize the database

Inside PostgreSQL, execute:

```sql
\set ON_ERROR_STOP on
\i /app/practice.sql
\i /app/seed.sql
```

The schema file creates all four relational tables.

The seed file imports character data through a temporary staging table, populates planets and techniques, and establishes foreign key relationships.

Run these initialization scripts only against a fresh database.

### 9. Verify the database

```sql
\dt
```

```sql
SELECT * FROM planets;
SELECT * FROM characters;
SELECT * FROM techniques;
SELECT * FROM character_techniques;
```

Expected record counts:

| Table | Records |
|---|---:|
| planets | 4 |
| characters | 13 |
| techniques | 5 |
| character_techniques | 7 |

## Example SQL Queries

### Retrieve all characters

```sql
SELECT * FROM characters;
```

### Filter characters by race

```sql
SELECT *
FROM characters
WHERE race = 'Saiyan';
```

### Retrieve the three strongest living characters

```sql
SELECT name, ki
FROM characters
WHERE is_alive = true
ORDER BY ki DESC
LIMIT 3;
```

### Calculate average power level

```sql
SELECT AVG(ki)
FROM characters;
```

### Count characters by race

```sql
SELECT race, COUNT(*)
FROM characters
GROUP BY race;
```

### Retrieve characters and their planets

```sql
SELECT characters.name AS character_name,
       planets.name AS planet_name
FROM characters
JOIN planets
ON characters.planet_id = planets.id;
```

### Retrieve characters and their techniques

```sql
SELECT characters.name AS character_name,
       techniques.name AS technique_name,
       character_techniques.mastery_level
FROM characters
JOIN character_techniques
ON characters.id = character_techniques.character_id
JOIN techniques
ON character_techniques.technique_id = techniques.id;
```

## Database Persistence

Docker named volumes preserve database records when containers are stopped or removed.

Stop the container:

```bash
docker stop dbz-postgres
```

The named volume retains the database. Recreate the container using the original Docker run command and the same volume to regain access to the stored records.

## Database Backup

Create a PostgreSQL backup:

```bash
docker exec dbz-postgres pg_dump \
  -U cp_user -d cp_db > dbz_backup.sql
```

Restore the backup into an empty database:

```bash
docker exec -i dbz-postgres psql \
  -v ON_ERROR_STOP=1 \
  -U cp_user -d cp_db < dbz_backup.sql
```

Database backup files are excluded from version control.

## Learning Objectives

- [x] PostgreSQL installation using Docker
- [x] Docker images and containers
- [x] Persistent Docker volumes
- [x] Relational database design
- [x] SQL CREATE, READ, UPDATE and DELETE operations
- [x] Primary keys
- [x] Foreign keys
- [x] NOT NULL constraints
- [x] UNIQUE constraints
- [x] Composite UNIQUE constraints
- [x] CHECK constraints
- [x] DEFAULT values
- [x] CSV data importing
- [x] Database normalization
- [x] One-to-many relationships
- [x] Many-to-many relationships
- [x] Junction tables
- [x] SQL JOIN operations
- [x] Column aliases
- [x] Aggregate functions
- [x] Database backups and recovery
- [ ] Verify fresh installation using the final schema and seed scripts

## Future Development

This project establishes a foundation for future backend development using:

- Python
- Django
- Django ORM
- Django REST Framework
- RESTful APIs
- Automated testing
- React frontend integration

## Project Status

The relational database practical exercises are complete. Fresh installation testing of the final repository configuration remains pending.

## Author

Willie Sheppard

AI and Full Stack Software Engineering Student — Code Platoon

GitHub: https://github.com/willunrendered78

## Disclaimer

This is an independent educational project. Dragon Ball Z characters and related intellectual property belong to their respective owners. Character statistics and mastery levels are illustrative educational data and are not intended to represent official canon.