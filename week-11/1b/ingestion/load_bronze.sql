\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS bronze_amazonbooks;

CREATE TABLE IF NOT EXISTS bronze_amazonbooks.books (
    isbn TEXT,
    title TEXT,
    author TEXT,
    year TEXT,
    publisher TEXT
);

CREATE TABLE IF NOT EXISTS bronze_amazonbooks.users (
    user_id TEXT,
    fname TEXT,
    lname TEXT,
    age TEXT,
    gender TEXT,
    occupation_id TEXT,
    education_id TEXT
);

CREATE TABLE IF NOT EXISTS bronze_amazonbooks.ratings (
    isbn TEXT,
    user_id TEXT,
    rating TEXT,
    datetime TEXT
);

CREATE TABLE IF NOT EXISTS bronze_amazonbooks.occupations (
    occupation_id TEXT,
    name TEXT
);

CREATE TABLE IF NOT EXISTS bronze_amazonbooks.education_levels (
    education_id TEXT,
    name TEXT
);

BEGIN;

TRUNCATE TABLE
    bronze_amazonbooks.books,
    bronze_amazonbooks.users,
    bronze_amazonbooks.ratings,
    bronze_amazonbooks.occupations,
    bronze_amazonbooks.education_levels;

\encoding WIN1252
\copy bronze_amazonbooks.books (isbn, title, author, year, publisher) FROM 'books.csv' WITH (FORMAT csv, HEADER true)
\encoding UTF8
\copy bronze_amazonbooks.users (user_id, fname, lname, age, gender, occupation_id, education_id) FROM 'users.csv' WITH (FORMAT csv, HEADER true)
\copy bronze_amazonbooks.ratings (isbn, user_id, rating, datetime) FROM 'ratings.csv' WITH (FORMAT csv, HEADER true)
\copy bronze_amazonbooks.occupations (occupation_id, name) FROM 'occupations.csv' WITH (FORMAT csv, HEADER true)
\copy bronze_amazonbooks.education_levels (education_id, name) FROM 'education_levels.csv' WITH (FORMAT csv, HEADER true)

COMMIT;