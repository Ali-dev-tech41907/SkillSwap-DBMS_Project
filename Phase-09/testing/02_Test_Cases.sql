-- SkillSwap | Phase 09 | Test Cases
-- Run ONE test section at a time in skillswap_db.
-- Expected constraint errors are intentional for negative tests.

-- TC-01: Valid user insert (expected: success)
BEGIN;
INSERT INTO users (full_name, email, password_hash, university, role)
VALUES ('Phase 9 Test User', 'phase9_test@example.com',
        'dummy_test_hash', 'Test University', 'student')
RETURNING user_id, full_name, email, role;
ROLLBACK;

-- TC-02: Duplicate email (expected: UNIQUE violation)
INSERT INTO users (full_name, email, password_hash, university, role)
SELECT 'Duplicate Email Test', email, 'dummy_test_hash',
       'Test University', 'student'
FROM users ORDER BY user_id LIMIT 1;

-- TC-03: Invalid role (expected: CHECK violation)
INSERT INTO users (full_name, email, password_hash, university, role)
VALUES ('Invalid Role Test', 'invalid_role_phase9@example.com',
        'dummy_test_hash', 'Test University', 'superuser');

-- TC-04: Invalid category FK (expected: foreign-key violation)
INSERT INTO skills (skill_name, category_id, description)
VALUES ('Phase9 Invalid Category Skill', -999999,
        'Test invalid category foreign key');

-- TC-05: Duplicate teaching-skill pair (expected: UNIQUE violation)
INSERT INTO user_teaching_skills (user_id, skill_id, proficiency_level)
SELECT user_id, skill_id, proficiency_level
FROM user_teaching_skills
ORDER BY user_id, skill_id LIMIT 1;

-- TC-06: Invalid proficiency (expected: CHECK violation)
INSERT INTO user_teaching_skills (user_id, skill_id, proficiency_level)
SELECT u.user_id, s.skill_id, 'Master'
FROM users u CROSS JOIN skills s
WHERE NOT EXISTS (
    SELECT 1 FROM user_teaching_skills uts
    WHERE uts.user_id = u.user_id AND uts.skill_id = s.skill_id
)
ORDER BY u.user_id, s.skill_id LIMIT 1;

-- TC-07: Self exchange request (expected: CHECK violation)
-- Assumes user_id 1 and skill IDs 1 and 2 exist.
INSERT INTO exchange_requests
    (sender_id, receiver_id, teach_skill_id, learn_skill_id, status)
VALUES (1, 1, 1, 2, 'Pending');

-- TC-08: New request trigger (expected: notification for receiver)
BEGIN;
INSERT INTO exchange_requests
    (sender_id, receiver_id, teach_skill_id, learn_skill_id, status)
VALUES (1, 2, 1, 2, 'Pending')
RETURNING request_id, sender_id, receiver_id;
SELECT notification_id, user_id, message, created_at
FROM notifications
WHERE user_id = 2
  AND message = 'You have received a new skill exchange request.'
ORDER BY notification_id DESC LIMIT 5;
ROLLBACK;

-- TC-09: Request status trigger (expected: notification for sender)
BEGIN;
INSERT INTO exchange_requests
    (sender_id, receiver_id, teach_skill_id, learn_skill_id, status)
VALUES (1, 2, 1, 2, 'Pending')
RETURNING request_id \gset
UPDATE exchange_requests SET status = 'Accepted'
WHERE request_id = :request_id
RETURNING request_id, sender_id, status;
SELECT notification_id, user_id, message, created_at
FROM notifications
WHERE user_id = 1
  AND message = 'Your exchange request status has changed to Accepted.'
ORDER BY notification_id DESC LIMIT 5;
ROLLBACK;

-- TC-10: Session completion trigger (expected: both participants notified)
-- Run statements in this section sequentially in the same transaction.
BEGIN;
INSERT INTO exchange_requests
    (sender_id, receiver_id, teach_skill_id, learn_skill_id, status)
VALUES (1, 2, 1, 2, 'Accepted')
RETURNING request_id \gset
INSERT INTO sessions (request_id, session_date, start_time, end_time, status)
VALUES (:request_id, CURRENT_DATE, TIME '10:00', TIME '11:00', 'Scheduled')
RETURNING session_id \gset
UPDATE sessions SET status = 'Completed'
WHERE session_id = :session_id
RETURNING session_id, request_id, status;
SELECT notification_id, user_id, message, created_at
FROM notifications
WHERE user_id IN (1, 2)
  AND message = 'Your skill exchange session has been completed.'
ORDER BY notification_id DESC LIMIT 10;
ROLLBACK;

-- TC-11: Invalid session time (expected: CHECK violation)
INSERT INTO sessions (request_id, session_date, start_time, end_time, status)
SELECT request_id, CURRENT_DATE, TIME '12:00', TIME '11:00', 'Scheduled'
FROM exchange_requests ORDER BY request_id LIMIT 1;

-- TC-12: Invalid review rating (expected: CHECK violation)
INSERT INTO reviews (session_id, reviewer_id, reviewee_id, rating, comment)
SELECT s.session_id, er.sender_id, er.receiver_id, 6, 'Invalid rating test'
FROM sessions s
JOIN exchange_requests er ON er.request_id = s.request_id
WHERE er.sender_id <> er.receiver_id
ORDER BY s.session_id LIMIT 1;

-- TC-13: Duplicate review (expected: UNIQUE violation)
INSERT INTO reviews (session_id, reviewer_id, reviewee_id, rating, comment)
SELECT session_id, reviewer_id, reviewee_id, rating, comment
FROM reviews ORDER BY review_id LIMIT 1;

-- TC-14: Invalid availability time (expected: CHECK violation)
INSERT INTO availability (user_id, available_date, start_time, end_time)
SELECT user_id, CURRENT_DATE, TIME '15:00', TIME '14:00'
FROM users ORDER BY user_id LIMIT 1;

-- TC-15: Invalid report status (expected: CHECK violation)
INSERT INTO reports (reporter_id, reported_user_id, reason, status)
SELECT u1.user_id, u2.user_id, 'Phase 9 invalid status test', 'Unknown'
FROM users u1 JOIN users u2 ON u1.user_id <> u2.user_id
ORDER BY u1.user_id, u2.user_id LIMIT 1;
