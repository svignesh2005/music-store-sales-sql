# Chinook Database Setup

## Overview

This document explains how to download, install, and configure the Chinook sample database for the Music Store Sales Analysis Using SQL project.

Each contributor must set up the database locally before executing the SQL analysis queries.

## Database Information

- Database name: `chinook`
- Database engine: PostgreSQL
- GUI tool: pgAdmin 4
- Dataset: Chinook Music Store Database
- Source: https://github.com/lerocha/chinook-database/releases
- SQL script: `Chinook_PostgreSql.sql`

## Setup Procedure

1. Download the PostgreSQL version of the Chinook SQL script from the source link.
2. Open pgAdmin 4.
3. Create a database named `chinook`.
4. Open Query Tool connected to the `chinook` database.
5. Open and execute the downloaded `Chinook_PostgreSql.sql` script.
6. Wait for the script execution to complete.
7. Verify that the database tables have been created successfully.
8. Check the record counts to confirm that the dataset was imported correctly.

## Database Verification

After importing the dataset, verify the tables and their record counts using PostgreSQL queries.

The database should contain the tables required for customer, invoice, employee, artist, album, track, genre, and playlist analysis.

## Setup Status

Database imported and verified by the project contributors.

## Notes

- The database is installed locally on each contributor's computer.
- Each contributor is responsible for their own database setup.
- Database credentials and local database files must not be committed to GitHub.
- Both contributors should use the same Chinook dataset to ensure consistent query results.