-- Three SkillSwap views. Run after Phase-06 schema.
-- View 1: access-limited public student profile; password_hash is excluded.
CREATE OR REPLACE VIEW vw_public_student_profiles AS
SELECT user_id,full_name,university,bio,profile_image,created_at
FROM users WHERE role='student';

-- View 2: reporting summary of received reviews.
CREATE OR REPLACE VIEW vw_user_review_summary AS
SELECT u.user_id,u.full_name,COUNT(r.review_id) AS review_count,
       ROUND(AVG(r.rating),2) AS average_rating
FROM users u LEFT JOIN reviews r ON r.reviewee_id=u.user_id
GROUP BY u.user_id,u.full_name;

-- View 3: exchange-request report with readable names and skill names.
CREATE OR REPLACE VIEW vw_exchange_request_details AS
SELECT er.request_id,a.full_name AS sender_name,b.full_name AS receiver_name,
       st.skill_name AS offered_skill,sw.skill_name AS wanted_skill,
       er.status,er.created_at
FROM exchange_requests er JOIN users a ON a.user_id=er.sender_id
JOIN users b ON b.user_id=er.receiver_id
JOIN skills st ON st.skill_id=er.teach_skill_id
JOIN skills sw ON sw.skill_id=er.learn_skill_id;

-- Test:
SELECT * FROM vw_public_student_profiles ORDER BY user_id LIMIT 10;
SELECT * FROM vw_user_review_summary ORDER BY average_rating DESC NULLS LAST;
SELECT * FROM vw_exchange_request_details ORDER BY request_id LIMIT 10;

-- Security note: a view alone does not secure base tables. Configure GRANT/REVOKE too.
