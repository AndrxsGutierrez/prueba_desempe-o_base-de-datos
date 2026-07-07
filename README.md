# Relational Databases

EcoMarket Riwi S.A.S., a company dedicated to the commercialization and distribution of fresh food for supermarkets, restaurants, and specialized stores in different cities across the country.

## Technologies

- **PostgreSQL 17** — database engine
- **Docker / Docker Compose** — isolated container, without installing Postgres locally
- **SQL Client** — DataGrip, pgAdmin, DBeaver, or `psql`

## Requirements

To work with this database, you will need:

- **Docker** — to run the PostgreSQL container. There is no need to install Postgres on your system: Docker downloads the `postgres:17` image and runs it in an isolssated container.
- **An SQL client** to connect to the database. Use whichever you prefer:
  - **DataGrip** (JetBrains).
  - **pgAdmin** — web-based, dedicated to Postgres.
  - **DBeaver** — multiplatform, free.
  - **psql** — CLI client, included in the Postgres image.

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/AndrxsGutierrez/prueba_desempe-o_base-de-datos.git
   cd folder
   ```

2. Start the container:
   ```bash
   docker compose up -d
   ```

3. Create the schema and load the test data found in the `db.sql` file, and import all the data using the CSV files.

4. Connect the SQL client using these credentials:
   - Host: `localhost`
   - Port: `5833` (host machine port; internally the container exposes Postgres port `5432`).
   - Database: `prueba`
   - User: `andres`
   - Password: `123456`

5. To stop the container when you are finished:
   ```bash
   docker compose down
   ```

## Queries included in `query.sql`

-
You can find them in the query.sql file
-

## Author

Andres Gutierrez

