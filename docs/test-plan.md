# Test Plan

## Objective

Check student management workflows at the UI and database layers, and confirm that displayed student and enrollment data matches MySQL records.

## Scope

- Student registration with valid, missing, malformed, and duplicate values
- Student record updates and persistence
- Search and filtering
- Deletion and related enrollment behavior
- SQL verification using SELECT, WHERE, and JOIN queries
- Regression checks for required values, uniqueness, record counts, and relationships

## Sample database

The included schema and synthetic records are for local practice only. It models students, courses, and enrollments with primary, unique, and foreign key constraints. It is not connected to a UI application. Validate product requirements and deletion rules before applying these cases to a real system.

Run SQL only on a disposable local database named student_management_test. Do not run setup scripts against production or shared data.

## Preconditions

- A test environment and authorized test account are available.
- MySQL access is limited to the approved test schema.
- Requirements define mandatory fields, duplicate rules, and delete behavior.
- Test data contains no real student personal information.

## Approach

Execute each UI case and verify the resulting row with the matching SQL query. For updates, verify changed fields and unchanged fields. For deletions, confirm the expected record and relationship behavior. Run read-only regression queries after each change. Record actual output, status, date, and sanitized evidence in the execution log.

## Entry criteria

- Test environment is reachable.
- Schema and endpoint/UI requirements are known.
- Test data and database access are approved.

## Exit criteria

- In-scope cases have actual results and status.
- UI/database mismatches are reproduced and filed or triaged.
- Regression checks are recorded after changes.
- Blocked and untested cases include a reason.
