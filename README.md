# Student Management System: Database and Regression Testing

A manual QA portfolio project for validating student registration, record updates, search, deletion, and consistency between a user interface and MySQL.

## Project contents

- sql/01_schema.sql: isolated sample database schema with primary keys, unique constraints, and foreign keys.
- sql/02_sample_data.sql: synthetic records for local practice.
- sql/03_validation_queries.sql: SELECT, WHERE, JOIN, duplicate, missing-value, and comparison queries.
- sql/04_regression_checks.sql: read-only checks for record counts, required values, duplicates, and relationships.
- test-cases/test-cases.csv: UI, database, negative, and regression scenarios.
- docs/test-plan.md: scope and execution workflow.
- docs/execution-log.csv: blank log for actual results.
- defects/: Jira-style defect template and empty tracker.

## Database safety and test status

The SQL creates a database named student_management_test and uses synthetic example.test email addresses. Run it only in a disposable local MySQL instance. The scripts have not been run against a real student system. Test cases are prepared and marked Not Run; no execution results or defects are claimed.

The sample schema enforces unique student email and required first name, last name, and email. The sample records intentionally include NULL phone and date-of-birth values because those fields are optional in this example. Confirm actual application requirements before treating any field as required.

## Quick start

1. Install or open a local MySQL sandbox.
2. Review sql/01_schema.sql and confirm the selected server is disposable.
3. Run 01_schema.sql, then 02_sample_data.sql once.
4. Run read-only queries in 03_validation_queries.sql and 04_regression_checks.sql.
5. Import test-cases/test-cases.csv into Google Sheets or Excel and execute UI cases against a target application.
6. Compare UI values with SQL query results; record actual results in docs/execution-log.csv.
7. File only reproducible defects using defects/defect-report-template.md.

## Tools

- MySQL and SQL
- Manual UI testing
- Jira for defect tracking
- Google Sheets or Excel for test tracking

## Repository structure

    README.md
    sql/01_schema.sql
    sql/02_sample_data.sql
    sql/03_validation_queries.sql
    sql/04_regression_checks.sql
    docs/test-plan.md
    docs/execution-log.csv
    test-cases/test-cases.csv
    defects/defect-report-template.md
    defects/defect-log.csv
