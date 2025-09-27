# Library Management System Database

This repository contains a MySQL database schema for a Library Management System.

## How to Use
1. Install MySQL on your system.
2. Run the `library_management.sql` script in MySQL Workbench or a similar tool to create and populate the database.
3. The script includes:
   - Database creation
   - Table creation with constraints
   - Sample data for testing

## Schema Overview
- **Categories**: Stores book categories.
- **Authors**: Stores author details.
- **Books**: Stores book details with a foreign key to Categories.
- **Book_Authors**: Junction table for many-to-many relationship between Books and Authors.
- **Members**: Stores library member details.
- **Borrowing**: Tracks book borrowing records.

## Requirements
- MySQL 5.7 or later