# SkillSwap Data Dictionary

| Table | Column | PostgreSQL Type | Meaning | Constraints |
|---|---|---|---|---|
| users | user_id | INTEGER | Unique user identifier | PK, IDENTITY |
| users | full_name | VARCHAR(100) | User's full name | NOT NULL |
| users | email | VARCHAR(150) | Login/contact email | NOT NULL, UNIQUE |
| users | password_hash | TEXT | Stored password hash | NOT NULL |
| users | university | VARCHAR(150) | User's institution | NULL allowed |
| users | bio | TEXT | Profile biography | NULL allowed |
| users | profile_image | TEXT | Profile image reference | NULL allowed |
| users | role | VARCHAR(20) | Account role | DEFAULT 'student', CHECK student/admin |
| users | created_at | TIMESTAMP | Account creation time | DEFAULT CURRENT_TIMESTAMP |
| categories | category_id | INTEGER | Unique category identifier | PK, IDENTITY |
| categories | category_name | VARCHAR(80) | Category label | NOT NULL, UNIQUE |
| categories | description | TEXT | Category description | NULL allowed |
| skills | skill_id | INTEGER | Unique skill identifier | PK, IDENTITY |
| skills | skill_name | VARCHAR(100) | Skill name | NOT NULL, UNIQUE |
| skills | category_id | INTEGER | Optional skill category | FK categories, ON DELETE SET NULL |
| skills | description | TEXT | Skill description | NULL allowed |
| user_teaching_skills | id | INTEGER | Teaching preference row identifier | PK, IDENTITY |
| user_teaching_skills | user_id | INTEGER | User offering the skill | FK users, NOT NULL, CASCADE |
| user_teaching_skills | skill_id | INTEGER | Skill being taught | FK skills, NOT NULL, CASCADE |
| user_teaching_skills | proficiency_level | VARCHAR(20) | Teaching proficiency | DEFAULT Beginner, CHECK allowed levels |
| user_learning_skills | id | INTEGER | Learning preference row identifier | PK, IDENTITY |
| user_learning_skills | user_id | INTEGER | User wanting to learn | FK users, NOT NULL, CASCADE |
| user_learning_skills | skill_id | INTEGER | Desired skill | FK skills, NOT NULL, CASCADE |
| user_learning_skills | desired_level | VARCHAR(20) | Desired learning level | DEFAULT Beginner, CHECK allowed levels |
| exchange_requests | request_id | INTEGER | Unique exchange request | PK, IDENTITY |
| exchange_requests | sender_id | INTEGER | User sending request | FK users, NOT NULL, CASCADE |
| exchange_requests | receiver_id | INTEGER | User receiving request | FK users, NOT NULL, CASCADE |
| exchange_requests | teach_skill_id | INTEGER | Skill sender offers | FK skills, NOT NULL |
| exchange_requests | learn_skill_id | INTEGER | Skill sender wants | FK skills, NOT NULL |
| exchange_requests | status | VARCHAR(20) | Request lifecycle status | DEFAULT Pending, CHECK allowed statuses |
| exchange_requests | created_at | TIMESTAMP | Request creation time | DEFAULT CURRENT_TIMESTAMP |
| sessions | session_id | INTEGER | Unique session identifier | PK, IDENTITY |
| sessions | request_id | INTEGER | Related exchange request | FK exchange_requests, NOT NULL, CASCADE |
| sessions | session_date | DATE | Scheduled session date | NOT NULL |
| sessions | start_time | TIME | Session start time | NOT NULL |
| sessions | end_time | TIME | Session end time | NOT NULL, CHECK end_time > start_time |
| sessions | status | VARCHAR(20) | Session status | DEFAULT Scheduled, CHECK allowed statuses |
| availability | availability_id | INTEGER | Unique availability slot | PK, IDENTITY |
| availability | user_id | INTEGER | User offering availability | FK users, NOT NULL, CASCADE |
| availability | available_date | DATE | Date of availability | NOT NULL |
| availability | start_time | TIME | Availability start | NOT NULL |
| availability | end_time | TIME | Availability end | NOT NULL, CHECK end_time > start_time |
| reviews | review_id | INTEGER | Unique review identifier | PK, IDENTITY |
| reviews | session_id | INTEGER | Reviewed session | FK sessions, NOT NULL, CASCADE |
| reviews | reviewer_id | INTEGER | User writing review | FK users, NOT NULL, CASCADE |
| reviews | reviewee_id | INTEGER | User receiving review | FK users, NOT NULL, CASCADE |
| reviews | rating | INTEGER | Review score | NOT NULL, CHECK 1 through 5 |
| reviews | comment | TEXT | Written feedback | NULL allowed |
| reviews | created_at | TIMESTAMP | Review creation time | DEFAULT CURRENT_TIMESTAMP |
| notifications | notification_id | INTEGER | Unique notification identifier | PK, IDENTITY |
| notifications | user_id | INTEGER | Notification recipient | FK users, NOT NULL, CASCADE |
| notifications | message | TEXT | Notification content | NOT NULL |
| notifications | is_read | BOOLEAN | Read/unread state | DEFAULT FALSE |
| notifications | created_at | TIMESTAMP | Notification creation time | DEFAULT CURRENT_TIMESTAMP |
| reports | report_id | INTEGER | Unique report identifier | PK, IDENTITY |
| reports | reporter_id | INTEGER | User submitting report | FK users, NOT NULL, CASCADE |
| reports | reported_user_id | INTEGER | User being reported | FK users, NOT NULL, CASCADE |
| reports | reason | TEXT | Reason for report | NOT NULL |
| reports | status | VARCHAR(20) | Report handling status | DEFAULT Pending, CHECK allowed statuses |
| reports | created_at | TIMESTAMP | Report creation time | DEFAULT CURRENT_TIMESTAMP |
