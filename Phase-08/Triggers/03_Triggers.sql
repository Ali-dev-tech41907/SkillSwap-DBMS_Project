-- SkillSwap - Phase 08: Database Triggers
-- File: 03_Triggers.sql
-- Run this file in the skillswap_db database.

-- Trigger 1: Notify receiver when a new exchange request is created.
CREATE OR REPLACE FUNCTION fn_notify_new_exchange_request()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO notifications (user_id, message)
    VALUES (
        NEW.receiver_id,
        'You have received a new skill exchange request.'
    );
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_new_exchange_request ON exchange_requests;
CREATE TRIGGER trg_new_exchange_request
AFTER INSERT ON exchange_requests
FOR EACH ROW
EXECUTE FUNCTION fn_notify_new_exchange_request();


-- Trigger 2: Notify sender when exchange request status changes.
CREATE OR REPLACE FUNCTION fn_notify_request_status_change()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.status IS DISTINCT FROM NEW.status THEN
        INSERT INTO notifications (user_id, message)
        VALUES (
            NEW.sender_id,
            'Your exchange request status has changed to ' || NEW.status || '.'
        );
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_request_status_change ON exchange_requests;
CREATE TRIGGER trg_request_status_change
AFTER UPDATE OF status ON exchange_requests
FOR EACH ROW
EXECUTE FUNCTION fn_notify_request_status_change();


-- Trigger 3: Notify both participants when a session becomes Completed.
CREATE OR REPLACE FUNCTION fn_notify_session_completion()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    v_sender_id INTEGER;
    v_receiver_id INTEGER;
BEGIN
    SELECT sender_id, receiver_id
    INTO v_sender_id, v_receiver_id
    FROM exchange_requests
    WHERE request_id = NEW.request_id;

    IF v_sender_id IS NOT NULL AND v_receiver_id IS NOT NULL THEN
        INSERT INTO notifications (user_id, message)
        VALUES
            (v_sender_id, 'Your skill exchange session has been completed.'),
            (v_receiver_id, 'Your skill exchange session has been completed.');
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_session_completion ON sessions;
CREATE TRIGGER trg_session_completion
AFTER UPDATE OF status ON sessions
FOR EACH ROW
WHEN (
    OLD.status IS DISTINCT FROM NEW.status
    AND NEW.status = 'Completed'
)
EXECUTE FUNCTION fn_notify_session_completion();


-- Verification query: run after the trigger definitions above.
-- SELECT trigger_name, event_manipulation, event_object_table, action_timing
-- FROM information_schema.triggers
-- WHERE trigger_schema = 'public'
--   AND trigger_name IN (
--       'trg_new_exchange_request',
--       'trg_request_status_change',
--       'trg_session_completion'
--   )
-- ORDER BY trigger_name;
