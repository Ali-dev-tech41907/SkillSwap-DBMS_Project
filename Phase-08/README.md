# SkillSwap — Phase 08: Database Triggers

## 1. Overview

Phase 08 implements PostgreSQL database triggers for the SkillSwap project. The triggers automatically create notifications when important exchange-request and session events occur.

- **Database:** `skillswap_db`
- **DBMS:** PostgreSQL

## 2. Implemented Triggers

### Trigger 1: New Exchange Request

- **Trigger:** `trg_new_exchange_request`
- **Table:** `exchange_requests`
- **Event:** `AFTER INSERT`
- **Function:** `fn_notify_new_exchange_request`

When a new exchange request is created, this trigger inserts a notification for the receiver in the `notifications` table.

### Trigger 2: Exchange Request Status Change

- **Trigger:** `trg_request_status_change`
- **Table:** `exchange_requests`
- **Event:** `AFTER UPDATE OF status`
- **Function:** `fn_notify_request_status_change`

When an exchange request's status changes, this trigger inserts a notification for the sender. It checks that the old and new status values are different.

### Trigger 3: Session Completion

- **Trigger:** `trg_session_completion`
- **Table:** `sessions`
- **Event:** `AFTER UPDATE OF status`
- **Function:** `fn_notify_session_completion`

When a session changes to `Completed`, this trigger finds the sender and receiver linked to the exchange request and inserts a notification for both participants.

## 3. Project Files and Evidence

- `triggers/03_Triggers.sql` — trigger functions, trigger definitions, and verification query.
- `screenshots/execution_evidence/Trigger_01_Creation.png` — trigger creation output.
- `screenshots/execution_evidence/Trigger_02_Verification.png` — verification result showing the triggers.
- `screenshots/execution_evidence/Trigger_03_New_Request_Test.png` — new request trigger test.
- `screenshots/execution_evidence/Trigger_04_Status_Update_Test.png` — request status update trigger test.
- `screenshots/execution_evidence/Trigger_05_Session_Completion_Test.png` — session completion trigger test.

Place your actual pgAdmin screenshots in `screenshots/execution_evidence/`. Do not use placeholder or fabricated screenshots.

## 4. How to Execute

1. Open pgAdmin and connect to PostgreSQL.
2. Select the `skillswap_db` database.
3. Open Query Tool.
4. Open or paste the contents of `triggers/03_Triggers.sql`.
5. Execute the script.
6. Run the verification query included at the end.
7. Confirm that the three trigger names appear in the result.

The script uses `CREATE OR REPLACE FUNCTION` and `DROP TRIGGER IF EXISTS`, so it can be run again to recreate the trigger definitions.

## 5. Testing Procedure

Test the triggers using suitable records:

1. Insert a new row into `exchange_requests`, then check that the receiver receives a notification.
2. Change an exchange request's status, then check that the sender receives a notification.
3. Change a session's status to `Completed`, then check that both participants receive notifications.

For temporary tests, use a transaction with `BEGIN` and finish with `ROLLBACK` after checking the results. This undoes the test changes made within that transaction. Save genuine pgAdmin results as screenshots in the evidence folder.

## 6. Expected Outcome

After successful execution and verification, the database should have these three triggers:

- `trg_new_exchange_request`
- `trg_request_status_change`
- `trg_session_completion`

They automate notification creation for the corresponding SkillSwap events.
