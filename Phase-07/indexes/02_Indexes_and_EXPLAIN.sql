-- Run each BEFORE EXPLAIN first; then create index + ANALYZE; then run AFTER.
-- Index 1 BEFORE:
EXPLAIN (ANALYZE,BUFFERS)
SELECT notification_id,message,created_at FROM notifications
WHERE user_id=1 AND is_read=FALSE ORDER BY created_at DESC;

CREATE INDEX IF NOT EXISTS idx_notifications_user_read_created
ON notifications(user_id,is_read,created_at DESC);
ANALYZE notifications;

-- Index 1 AFTER: run same query again.
EXPLAIN (ANALYZE,BUFFERS)
SELECT notification_id,message,created_at FROM notifications
WHERE user_id=1 AND is_read=FALSE ORDER BY created_at DESC;

-- Index 2 BEFORE:
EXPLAIN (ANALYZE,BUFFERS)
SELECT request_id,receiver_id,teach_skill_id,learn_skill_id,created_at
FROM exchange_requests
WHERE sender_id=10 AND status='Accepted' ORDER BY created_at DESC;

CREATE INDEX IF NOT EXISTS idx_exchange_requests_sender_status_created
ON exchange_requests(sender_id,status,created_at DESC);
ANALYZE exchange_requests;

-- Index 2 AFTER: run same query again.
EXPLAIN (ANALYZE,BUFFERS)
SELECT request_id,receiver_id,teach_skill_id,learn_skill_id,created_at
FROM exchange_requests
WHERE sender_id=10 AND status='Accepted' ORDER BY created_at DESC;

-- Do not invent timings. On small data PostgreSQL may correctly choose Seq Scan.
