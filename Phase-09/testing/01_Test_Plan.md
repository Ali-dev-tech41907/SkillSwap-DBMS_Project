# SkillSwap — Phase 09 Test Plan

## Purpose
Test the SkillSwap PostgreSQL database for valid and invalid inputs, constraints, and the three Phase-08 triggers.

## Environment
- DBMS: PostgreSQL
- Database: `skillswap_db`
- Tool: pgAdmin Query Tool
- Execute each test separately.
- Use transactions and ROLLBACK for temporary trigger tests where shown.

## Test cases

| ID | Test | Expected result |
|---|---|---|
| TC-01 | Insert a valid student user | Insert succeeds |
| TC-02 | Insert a duplicate email | UNIQUE constraint rejects it |
| TC-03 | Insert an unsupported user role | CHECK constraint rejects it |
| TC-04 | Insert a skill with a non-existing category ID | Foreign key rejects it |
| TC-05 | Insert an existing user/skill teaching pair | UNIQUE constraint rejects it |
| TC-06 | Insert an unsupported proficiency level | CHECK constraint rejects it |
| TC-07 | Send an exchange request to oneself | CHECK constraint rejects it |
| TC-08 | Insert a valid exchange request | Receiver gets a notification |
| TC-09 | Change an exchange request status | Sender gets a notification |
| TC-10 | Complete a session | Both exchange participants get notifications |
| TC-11 | Set session end time before start time | CHECK constraint rejects it |
| TC-12 | Insert a review rating outside 1–5 | CHECK constraint rejects it |
| TC-13 | Submit a second review by same reviewer for same session | UNIQUE constraint rejects it |
| TC-14 | Set availability end time before start time | CHECK constraint rejects it |
| TC-15 | Insert an unsupported report status | CHECK constraint rejects it |

## Evidence procedure
1. Run each test in pgAdmin.
2. Capture the SQL and result/error in a screenshot.
3. Save screenshots in `screenshots/execution_evidence/`.
4. Record the actual outcome in `03_Test_Results.md`.
5. Do not mark a test PASS until it has been executed.

## Notes
- For negative tests, the expected constraint error means the test passed.
- Run negative tests one at a time. If a transaction is aborted, issue `ROLLBACK`.
- Tests TC-05 and TC-13 require at least one existing teaching-skill pair and review row.
- Tests TC-07 to TC-10 assume user IDs 1 and 2 and skill IDs 1 and 2 exist. Check these IDs before running.
