-- SkillSwap Phase-07 | PostgreSQL | Run after Phase-06 sample data

-- Q1 English: Which users offer which skills, and at what proficiency?
SELECT u.user_id,u.full_name,s.skill_name,uts.proficiency_level
FROM users u JOIN user_teaching_skills uts ON uts.user_id=u.user_id
JOIN skills s ON s.skill_id=uts.skill_id ORDER BY u.user_id;

-- Q2 English: Which skills does each user want to learn?
SELECT u.full_name,s.skill_name,uls.desired_level
FROM users u JOIN user_learning_skills uls ON uls.user_id=u.user_id
JOIN skills s ON s.skill_id=uls.skill_id ORDER BY u.full_name;

-- Q3 English: Show requests with sender, receiver, offered and wanted skills.
SELECT er.request_id,a.full_name AS sender,b.full_name AS receiver,
       st.skill_name AS offered_skill,sw.skill_name AS wanted_skill,er.status
FROM exchange_requests er JOIN users a ON a.user_id=er.sender_id
JOIN users b ON b.user_id=er.receiver_id
JOIN skills st ON st.skill_id=er.teach_skill_id
JOIN skills sw ON sw.skill_id=er.learn_skill_id ORDER BY er.request_id;

-- Q4 English: Show sessions with the exchange participants.
SELECT se.session_id,se.session_date,se.status,a.full_name AS sender,b.full_name AS receiver
FROM sessions se JOIN exchange_requests er ON er.request_id=se.request_id
JOIN users a ON a.user_id=er.sender_id JOIN users b ON b.user_id=er.receiver_id
ORDER BY se.session_date;

-- Q5 English: Show all users and their reviews, including users without reviews (OUTER JOIN).
SELECT u.user_id,u.full_name,r.review_id,r.rating,r.comment
FROM users u LEFT JOIN reviews r ON r.reviewee_id=u.user_id
ORDER BY u.user_id,r.review_id;

-- Q6 English: Which skills have at least two teachers?
SELECT s.skill_name,COUNT(*) AS teacher_count
FROM skills s JOIN user_teaching_skills uts ON uts.skill_id=s.skill_id
GROUP BY s.skill_id,s.skill_name HAVING COUNT(*)>=2
ORDER BY teacher_count DESC,s.skill_name;

-- Q7 English: What is each reviewed user's average rating?
SELECT u.user_id,u.full_name,COUNT(r.review_id) AS review_count,
       ROUND(AVG(r.rating),2) AS average_rating
FROM users u JOIN reviews r ON r.reviewee_id=u.user_id
GROUP BY u.user_id,u.full_name HAVING COUNT(r.review_id)>=1
ORDER BY average_rating DESC;

-- Q8 English: Which categories contain at least five skills?
SELECT c.category_name,COUNT(s.skill_id) AS skill_count
FROM categories c JOIN skills s ON s.category_id=c.category_id
GROUP BY c.category_id,c.category_name HAVING COUNT(s.skill_id)>=5
ORDER BY skill_count DESC;

-- Q9 English: Which users sent more requests than the average sender?
SELECT u.user_id,u.full_name
FROM users u
WHERE (SELECT COUNT(*) FROM exchange_requests er WHERE er.sender_id=u.user_id)
 > (SELECT AVG(n) FROM (SELECT COUNT(*) AS n FROM exchange_requests GROUP BY sender_id) x)
ORDER BY u.user_id;

-- Q10 English: Which skills are both taught and wanted by users?
SELECT skill_id,skill_name FROM skills
WHERE skill_id IN (SELECT skill_id FROM user_teaching_skills)
AND skill_id IN (SELECT skill_id FROM user_learning_skills)
ORDER BY skill_name;

-- Q11 English: Which users have an average received rating above 3? (CORRELATED subquery)
SELECT u.user_id,u.full_name FROM users u
WHERE (SELECT AVG(r.rating) FROM reviews r WHERE r.reviewee_id=u.user_id)>3
ORDER BY u.user_id;

-- Q12 English: Rank users by the number of requests they sent (CTE + window function).
WITH totals AS (
 SELECT u.user_id,u.full_name,COUNT(er.request_id) AS sent_count
 FROM users u LEFT JOIN exchange_requests er ON er.sender_id=u.user_id
 GROUP BY u.user_id,u.full_name
)
SELECT user_id,full_name,sent_count,
       DENSE_RANK() OVER(ORDER BY sent_count DESC) AS request_rank
FROM totals ORDER BY request_rank,user_id;

-- Q13 English: Show each review and the average rating of its reviewee (window function).
SELECT review_id,reviewee_id,rating,
       ROUND(AVG(rating) OVER(PARTITION BY reviewee_id),2) AS reviewee_average
FROM reviews ORDER BY reviewee_id,review_id;

-- Q14 English: Which users are senders or receivers of any request? (UNION)
SELECT sender_id AS user_id FROM exchange_requests
UNION SELECT receiver_id FROM exchange_requests ORDER BY user_id;

-- Q15 English: Which users both teach and want to learn skills? (INTERSECT)
SELECT user_id FROM user_teaching_skills
INTERSECT SELECT user_id FROM user_learning_skills ORDER BY user_id;

-- Q16 English: Show pending requests with participant names.
SELECT er.request_id,a.full_name AS sender,b.full_name AS receiver,er.created_at
FROM exchange_requests er JOIN users a ON a.user_id=er.sender_id
JOIN users b ON b.user_id=er.receiver_id
WHERE er.status='Pending' ORDER BY er.created_at DESC;

-- Q17 English: How many sessions are there for each status?
SELECT status,COUNT(*) AS session_count FROM sessions
GROUP BY status ORDER BY status;

-- Q18 English: Show unread notifications for user 1.
SELECT notification_id,message,created_at FROM notifications
WHERE user_id=1 AND is_read=FALSE ORDER BY created_at DESC;

-- Q19 English: Which users have not received any review?
SELECT u.user_id,u.full_name FROM users u
WHERE NOT EXISTS (SELECT 1 FROM reviews r WHERE r.reviewee_id=u.user_id)
ORDER BY u.user_id;

-- Q20 English: Show reports with reporter and reported-user names.
SELECT rp.report_id,a.full_name AS reporter,b.full_name AS reported_user,rp.reason,rp.status
FROM reports rp JOIN users a ON a.user_id=rp.reporter_id
JOIN users b ON b.user_id=rp.reported_user_id ORDER BY rp.report_id;
