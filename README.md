Task 11 – PostgreSQL Index Types

Overview

This task demonstrates three important PostgreSQL index types: B-tree, GIN, and Partial Indexes.

Index Types

1. B-tree Index

- Used for faster searching, sorting, and comparison operations.
- Created on the "salary" column.
- Helps retrieve employees based on salary.

2. GIN Index

- Used for searching complex data types such as JSONB.
- Created on the "details" column.
- Helps search employee skills stored in JSONB data.

3. Partial Index

- Indexes only rows that satisfy a specific condition.
- Created on the "department" column.
- Includes only employees where "is_active = TRUE".

Practical Implementation

Created an "employees" table with the following columns:

- id
- name
- department
- salary
- is_active
- details (JSONB)

Implemented all three index types and tested them using SELECT queries.

Performance Analysis

Used "EXPLAIN ANALYZE" to examine query execution plans and understand how PostgreSQL executes queries using indexes.

How to Run

1. Open PostgreSQL using pgAdmin 4.
2. Select your database.
3. Open Query Tool.
4. Execute the "task11.sql" file.
5. Check the query results and index definitions.

Technologies Used

- PostgreSQL 19
- pgAdmin 4
- SQL
- JSONB

Learning Outcomes

- Understood B-tree indexing.
- Learned GIN indexing for JSONB data.
- Implemented partial indexes.
- Explored query execution using EXPLAIN ANALYZE.

Successfully explored three PostgreSQL index types and their practical use cases for improving database query performance.



