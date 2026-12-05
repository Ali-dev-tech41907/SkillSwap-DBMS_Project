-- SkillSwap Phase-06: Realistic sample data
-- Run AFTER 01_schema.sql on a CLEAN skillswap_db database.
-- Inserts: 50 users, 5 categories, 50 skills, 50 teaching rows,
-- 50 learning rows, 50 requests, 50 sessions, 50 availability rows,
-- 50 reviews, 500 notifications, and 30 reports.
-- Password hashes below are demonstration placeholders, not login-ready hashes.

INSERT INTO categories (category_name, description) VALUES
('Programming','Programming and software development'),
('Design','Graphic and UI/UX design'),
('Languages','Spoken and written languages'),
('Business','Business and management skills'),
('Other','Other student skills');

INSERT INTO users (full_name,email,password_hash,university,bio,role)
SELECT
  'Student ' || gs,
  'student' || gs || '@example.edu',
  'DEMO_HASH_NOT_FOR_AUTH_' || gs,
  CASE WHEN gs % 3 = 0 THEN 'North City University'
       WHEN gs % 3 = 1 THEN 'Global Tech Institute'
       ELSE 'Central University' END,
  'SkillSwap demo profile ' || gs,
  CASE WHEN gs = 1 THEN 'admin' ELSE 'student' END
FROM generate_series(1,50) AS gs;

-- 50 distinct skills, including the original SkillSwap starter skills.
INSERT INTO skills (skill_name,category_id,description) VALUES
('Python',1,'Python programming language'),
('JavaScript',1,'JavaScript web programming'),
('SQL',1,'Database management and SQL'),
('HTML & CSS',1,'Website structure and styling'),
('Photoshop',2,'Image editing and graphic design'),
('UI/UX Design',2,'User interface and experience design'),
('English',3,'English language'),
('Public Speaking',5,'Communication and presentation skills');

INSERT INTO skills (skill_name,category_id,description)
SELECT
  CASE WHEN gs <= 10 THEN 'Programming Skill ' || gs
       WHEN gs <= 20 THEN 'Design Skill ' || gs
       WHEN gs <= 30 THEN 'Language Skill ' || gs
       WHEN gs <= 40 THEN 'Business Skill ' || gs
       ELSE 'Other Skill ' || gs END,
  CASE WHEN gs <= 10 THEN 1
       WHEN gs <= 20 THEN 2
       WHEN gs <= 30 THEN 3
       WHEN gs <= 40 THEN 4 ELSE 5 END,
  'Demonstration skill record ' || gs
FROM generate_series(9,50) AS gs;

-- 50 unique user-skill teaching pairs.
INSERT INTO user_teaching_skills (user_id,skill_id,proficiency_level)
SELECT gs, gs, CASE WHEN gs % 3 = 0 THEN 'Expert'
                    WHEN gs % 3 = 1 THEN 'Beginner'
                    ELSE 'Intermediate' END
FROM generate_series(1,50) AS gs;

-- 50 unique user-skill learning pairs (offset skill IDs avoid duplicate pair conflicts).
INSERT INTO user_learning_skills (user_id,skill_id,desired_level)
SELECT gs, ((gs + 10 - 1) % 50) + 1,
       CASE WHEN gs % 3 = 0 THEN 'Advanced'
            WHEN gs % 3 = 1 THEN 'Beginner'
            ELSE 'Intermediate' END
FROM generate_series(1,50) AS gs;

INSERT INTO exchange_requests
(sender_id,receiver_id,teach_skill_id,learn_skill_id,status,created_at)
SELECT gs, ((gs % 50) + 1), gs, ((gs + 10 - 1) % 50) + 1,
       CASE WHEN gs % 4 = 0 THEN 'Accepted'
            WHEN gs % 4 = 1 THEN 'Pending'
            WHEN gs % 4 = 2 THEN 'Rejected'
            ELSE 'Cancelled' END,
       CURRENT_TIMESTAMP - (gs || ' days')::interval
FROM generate_series(1,50) AS gs;

INSERT INTO sessions (request_id,session_date,start_time,end_time,status)
SELECT gs, CURRENT_DATE + gs,
       TIME '09:00' + ((gs % 6) * INTERVAL '1 hour'),
       TIME '10:00' + ((gs % 6) * INTERVAL '1 hour'),
       CASE WHEN gs % 3 = 0 THEN 'Completed'
            WHEN gs % 3 = 1 THEN 'Scheduled'
            ELSE 'Cancelled' END
FROM generate_series(1,50) AS gs;

INSERT INTO availability (user_id,available_date,start_time,end_time)
SELECT gs, CURRENT_DATE + (gs % 30),
       TIME '10:00', TIME '12:00'
FROM generate_series(1,50) AS gs;

-- One review per session; reviewer and reviewee are different users.
INSERT INTO reviews (session_id,reviewer_id,reviewee_id,rating,comment)
SELECT gs, gs, ((gs % 50) + 1),
       ((gs - 1) % 5) + 1,
       'Demonstration feedback for completed skill exchange ' || gs
FROM generate_series(1,50) AS gs;

-- Largest table: exactly 500 notification records.
INSERT INTO notifications (user_id,message,is_read,created_at)
SELECT ((gs - 1) % 50) + 1,
       'SkillSwap notification message number ' || gs,
       (gs % 2 = 0),
       CURRENT_TIMESTAMP - (gs || ' minutes')::interval
FROM generate_series(1,500) AS gs;

INSERT INTO reports (reporter_id,reported_user_id,reason,status)
SELECT gs, ((gs % 50) + 1),
       'Demonstration report reason ' || gs,
       CASE WHEN gs % 3 = 0 THEN 'Resolved'
            WHEN gs % 3 = 1 THEN 'Pending'
            ELSE 'Reviewed' END
FROM generate_series(1,30) AS gs;

-- Verification: expected row counts after successful execution.
SELECT 'users' AS table_name, COUNT(*) AS row_count FROM users
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'skills', COUNT(*) FROM skills
UNION ALL SELECT 'user_teaching_skills', COUNT(*) FROM user_teaching_skills
UNION ALL SELECT 'user_learning_skills', COUNT(*) FROM user_learning_skills
UNION ALL SELECT 'exchange_requests', COUNT(*) FROM exchange_requests
UNION ALL SELECT 'sessions', COUNT(*) FROM sessions
UNION ALL SELECT 'availability', COUNT(*) FROM availability
UNION ALL SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL SELECT 'notifications', COUNT(*) FROM notifications
UNION ALL SELECT 'reports', COUNT(*) FROM reports
ORDER BY table_name;
