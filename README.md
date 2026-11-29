# DBZ PostgreSQL

A Dragon Ball Z-themed relational database project built with PostgreSQL, Docker, and SQL as part of my backend software engineering studies at Code Platoon.

## Project Overview

This project explores relational database design, data integrity, SQL operations, persistent storage, and database management using Dragon Ball Z characters and their attributes.

## Technology Stack

- PostgreSQL 18.6
- Docker
- SQL
- Git and GitHub
- Visual Studio Code

## Concepts Implemented

- Relational database design
- Primary keys and auto-incrementing IDs
- Database constraints
- Data validation
- CSV data imports
- SQL filtering, sorting, and aggregation
- Persistent Docker volumes
- Database backup and restoration
- Environment variables

## Database Schema

| Column | Data Type | Constraint |
|---|---|---|
| id | SERIAL | PRIMARY KEY |
| name | VARCHAR(100) | NOT NULL, UNIQUE |
| race | VARCHAR(50) | |
| planet | VARCHAR(50) | |
| ki | INTEGER | CHECK (ki >= 0) |
| is_alive | BOOLEAN | DEFAULT true |
| planet_id | INTEGER | FOREIGN KEY REFERENCES planets(id) |

## Relational Database Architecture

The DBZ PostgreSQL project now includes four relational tables:

| Table | Responsibility |
|---|---|
| characters | Character information and power levels |
| planets | Planet information |
| techniques | Combat techniques and KI costs |
| character_techniques | Many-to-many character and technique relationships |

### Concepts Implemented

- Primary and foreign keys
- One-to-many relationships
- Many-to-many relationships
- Junction tables
- Composite UNIQUE constraints
- CHECK constraints
- Default values
- Database seeding

### Development Progress

- [x] PostgreSQL and Docker environment
- [x] Persistent database storage
- [x] Relational database schema
- [x] Foreign key relationships
- [x] Planet seed data
- [x] One-to-many relationships
- [x] Many-to-many relationships
- [ ] Technique seed data
- [ ] Character relationship data
- [ ] SQL JOIN queries
- [ ] Data normalization and migration

This project serves as a practical foundation for Django ORM and backend development.

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/willunrendered78/dbz-postgresql.git
cd dbz-postgresql
```

### 2. Create a `.env` file

```dotenv
POSTGRES_USER=cp_user
POSTGRES_PASSWORD=your_local_password
POSTGRES_DB=cp_db
```

### 3. Build the Docker image

```bash
docker build -t dbz-postgres-img .
```

### 4. Create a persistent volume

```bash
docker volume create dbz_pgdata
```

### 5. Start the container

```bash
docker run -d --rm \
  --name dbz-postgres \
  --env-file .env \
  -p 127.0.0.1:5433:5432 \
  -v dbz_pgdata:/var/lib/postgresql \
  dbz-postgres-img
```

### 6. Connect to PostgreSQL

```bash
docker exec -it dbz-postgres psql -U cp_user -d cp_db
```

### 7. Create the database table

For a fresh database, execute:

```sql
\i /app/practice.sql
```

### 8. Import character data

```sql
COPY characters (name, race, planet, ki, is_alive)
FROM '/app/dbz_data.csv'
DELIMITER ',' CSV HEADER;
```

### 9. Populate planet data

For a fresh database, execute:

```sql
\i /app/seed.sql
```

## Example SQL Query

Retrieve the three strongest living characters:

```sql
SELECT name, ki
FROM characters
WHERE is_alive = true
ORDER BY ki DESC
LIMIT 3;
```

Expected output using the included practice dataset:

| Character | KI |
|---|---:|
| Frieza | 530000 |
| Vegeta | 18000 |
| Goku | 9000 |

## Development Roadmap

- [x] Docker environment configuration
- [x] PostgreSQL database creation
- [x] CSV data ingestion
- [x] Database constraints
- [x] SQL queries and aggregation
- [x] Database backup and restoration
- [ ] Foreign key relationships
- [ ] One-to-many relationships
- [ ] Many-to-many relationships
- [ ] SQL joins
- [ ] Database normalization
- [ ] Django ORM integration
- [ ] REST API development

## Author

**Willie Sheppard**

Software Engineering | Backend Development | AI Engineering

[GitHub Profile](https://github.com/willunrendered78)

## Acknowledgments

- Code Platoon Software Engineering Curriculum
- PostgreSQL Documentation
- Docker Documentation

This is an independent educational project. Dragon Ball Z characters belong to their respective copyright holders. Character power levels are illustrative practice data.