# Concepts and Viva Notes — Phase 07

## JOIN
JOIN combines related rows using matching columns, commonly a PK and FK. INNER JOIN returns matching rows only. LEFT JOIN keeps every left-table row even when no right-side match exists; missing right values are NULL. LEFT JOIN is an OUTER JOIN.

## GROUP BY and HAVING
GROUP BY creates groups so aggregates such as COUNT, AVG, SUM, MIN and MAX can calculate per group. WHERE filters rows before grouping; HAVING filters groups after aggregation.

## Subquery
A subquery is a SELECT inside another SQL statement. It can be used with IN, EXISTS or comparison operators. A correlated subquery refers to a column from the outer query; Q11 refers to `u.user_id`.

## CTE and window functions
A CTE starts with WITH and names a temporary result for one statement. A window function calculates across related rows without collapsing them like GROUP BY. DENSE_RANK ranks rows; AVG(...) OVER(PARTITION BY ...) calculates a per-group average while keeping individual rows.

## Set operations
UNION combines results and removes duplicates; UNION ALL keeps duplicates; INTERSECT returns common rows; EXCEPT returns rows in the first result but not the second. Both queries need matching column counts and compatible types.

## View
A view is a named saved SELECT query that can be queried like a virtual table. It simplifies reporting and can expose selected columns. A view alone is not a complete security boundary: restrict base-table permissions and grant suitable access to the view.

## Index
An index is a data structure that can help PostgreSQL find rows faster, like a book's index. It costs storage and adds work to INSERT/UPDATE/DELETE. A composite index has multiple columns; order matters. Do not create duplicate indexes without reason.

## EXPLAIN
EXPLAIN shows PostgreSQL's plan. EXPLAIN ANALYZE runs the query and reports actual timings and row counts. Seq Scan reads table rows sequentially; Index Scan uses an index; Bitmap scans combine index lookup with table-page access. Small tables may be faster with Seq Scan.

## Trigger (Phase 08, not Phase 07)
A trigger is database code that runs automatically when a defined event occurs, such as INSERT, UPDATE or DELETE. In PostgreSQL a trigger calls a trigger function. SkillSwap examples: audit request-status changes, create a notification after request acceptance, or enforce a complex business rule. The brief requires at least three triggers in Phase 08, not Phase 07.

## Q1–Q20 explanation
Q1: links users, teaching preferences and skills to show what each user teaches.
Q2: links users, learning preferences and skills to show desired skills.
Q3: joins requests to users twice and skills twice because each request has sender/receiver and offered/wanted skill.
Q4: links sessions to request and both participants.
Q5: LEFT JOIN keeps users even when they have no review.
Q6: counts teachers per skill and keeps skills with at least two.
Q7: calculates review count and average per reviewee.
Q8: counts skills per category and keeps categories with five or more.
Q9: compares each user's sent-request count with the average count per sender.
Q10: IN subqueries find skills that appear in both preference tables.
Q11: correlated subquery calculates each user's average received rating.
Q12: CTE totals sent requests; DENSE_RANK ranks users.
Q13: window AVG shows reviewee average alongside each review.
Q14: UNION lists distinct sender/receiver user IDs.
Q15: INTERSECT finds users in both teaching and learning tables.
Q16: lists pending requests with participant names.
Q17: counts sessions per status.
Q18: lists unread notifications for user_id 1.
Q19: NOT EXISTS finds users with no received review.
Q20: joins reports to users twice for reporter and reported user names.

## Viva questions and short answers
1. JOIN? Combines related rows using a matching condition.
2. INNER vs LEFT JOIN? INNER returns matches; LEFT preserves every left row.
3. Why is Q5 outer join? It uses LEFT JOIN and keeps users with no review.
4. WHERE vs HAVING? WHERE filters rows; HAVING filters groups.
5. Subquery? A query nested inside another query.
6. Correlated subquery? Inner query refers to outer query; Q11 uses `u.user_id`.
7. CTE? A named temporary result introduced by WITH.
8. Window function? Calculates across related rows without collapsing them.
9. UNION vs UNION ALL? UNION removes duplicates; UNION ALL retains them.
10. INTERSECT? Returns common rows from two query results.
11. View? A named saved SELECT query.
12. Does a view automatically secure tables? No, configure privileges too.
13. Index? A data structure that can speed up some lookups.
14. Index cost? Extra storage and slower writes due to index maintenance.
15. Composite index? An index on multiple columns.
16. EXPLAIN? Shows the query execution plan.
17. Seq Scan? Reads the table sequentially.
18. Does every index make a query faster? No; depends on data size, selectivity and planner estimates.
19. Trigger? Automatically runs database code when a specified event occurs.
20. Are triggers required in Phase 07? No, they are listed in Phase 08.
