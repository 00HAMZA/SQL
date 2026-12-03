-- migrate:up
CREATE TYPE projectStatus AS ENUM ('active', 'completed', 'archived');

CREATE TYPE taskStatus AS ENUM ('pending', 'inProgress', 'completed', 'cancelled');

CREATE TYPE memberRole AS ENUM ('owner', 'admin', 'member');

CREATE TABLE
    users (
        id UUID PRIMARY KEY DEFAULT gen_random_uuid (),
        email TEXT NOT NULL UNIQUE,
        fullName TEXT NOT NULL,
        passwordHash TEXT NOT NULL,
        age INTEGER NOT NULL CHECK (age >= 18),
        status memberRole NOT NULL DEFAULT 'member',
        createdAt TIMESTAMP
        WITH
            TIME ZONE DEFAULT CURRENT_TIMESTAMP,
            updatedAt TIMESTAMP
        WITH
            TIME ZONE DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE
    posts (
        id INTEGER PRIMARY KEY,
        title VARCHAR(40),
        userId UUID NOT NULL,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE;
    )
CREATE TABLE
    projectMember (
        userId INTEGER,
        projectId INTEGER,
        role VARCHAR(40),
        PRIMARY KEY (userId, projectId) -- composite primary key (unique combo of two rows) 
    )
CREATE TABLE
    bluberry (
        age INTEGER,
        bigNumber BIGINT,
        price NUMERIC(7, 2),
        name VARCHAR(30), -- WITH 30 LENGHT 
        description TEXT, -- WITH OPEN LENGHT 
        password CHAR(8) --plain the rest with spaces
        book DATE -- example 2027-03-10
        ticket TIMESTAMP,
        timeWithZone TIMESTAMP
        WITH
            TIME ZONE,
            id UUID gen_random_uuid (), --universally unique identifier 
            detailes JSONB,
            --constraints force the data to be in a specefic chape 
            price NUMERIC(2, 4) CONSTRAINT price_not_negative CHECK (price >= 0),
            barcode TEXT UNIQUE,
            stock INTEGER DEFAULT 0
    )
    CREATE TABLE books(
        bookId INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
        authorId INT,
         PRIMARY KEY (bookId, authorId)
    )
    SELECT title, price * stock AS stockPrice FROM book WHERE number <> 0; -- OR statement
    SELECT price WHERE publishedId = 0 OR publisherId = 1; -- without IN method
    SELECT price WHERE publishedId IN (0, 1); -- IN method
    SELECT book WHERE title LIKE '%maps%'; -- it search just for the miniscule letters 
    SELECT bookm EHERE title ILIKE '%MAPS%' -- it ignores the majuscule and the manuscule 
    SELECT title FROM book WHERE barcode = NULL; -- the sql doseont fid the null row to you beciase he compares the null row in the table with the null in the query and the null = null gives unkown 
    SELECT titel FROM book WHERE barcode IS NULL;
    SELECT price FROM book DESC limit 3 OFFSET 9;
    SELECT title, price 
        CASE 
            WHEN price > 12 THEN 'budget'
            WHEN price < 20 THEN 'standart'
            ELSE 'premium'
            END AS label
            FROM books;
    SELECT trim(name) || ' ' || phone FROM customers ;
    SELECT COUNT(DISTINCT publisherId) FROM books;
    SELECT COUNT(*) AS total, COUNT(*) - COUNT(email) AS noEmail,  COUNT(*) - COUNT(phone) AS noPhone;
    SELECT bookId, SUM(quantity * unitPrice) AS revenue FROM salesLines GROUP BY bookId;
    SELECT productId, COUNT(*) FROM books GROUP BY productId ORDER BY COUNT(*) DESC;
    EXTRACT(YEAR FROM publishedAt) DATE '2024-09-10' publishedAt
    -- this is how SQL read the queries in this order : FROM , WHERE , ORDER BY, LIMIT, SELECT
    DELETE title FROM book WHERE usernameId = 3; -- delete one line 
    DELETE FROM books; -- delete all the columns line by line
    TRUNCATE books; -- delete all the content in one step
    -- we cannot truncate the table that have relation  with other table
    DROP TABLE books --remove the table itself 
INSERT INTO
    bluberry (detailes)
VALUES
    (
        'hamza@gmail.com',
        '{
        "theme": "dark",
        "language": "english",
        "notifications": true
    }'
    )
    CREATE TABLE
    customers (
        id INTEGER PRIMARY KEY,
        title VARCHAR(40),
        userId UUID NOT NULL,
        FOREIGN KEY (userId) REFERENCES sales (id) ON DELETE CASCADE;
    )
    CREATE TABLE
    sales (
        id INTEGER PRIMARY KEY,
        title VARCHAR(40),
        userId UUID NOT NULL,
    )
    SELECT c.username, s.salesId FROM customers LEFT JOIN sales ON c.userId = s.id;
    SELECT users.username, posts.title FROM users CROSS JOIN posts;
    -- migrate:down
DROP TYPE IF EXISTS memberRole;

DROP TYPE IF EXISTS taskStatus;

DROP TYPE IF EXISTS projectStatus;