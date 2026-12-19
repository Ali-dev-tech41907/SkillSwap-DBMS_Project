# SkillSwap Phase-07 — A to Z Guide
Group 26 | PostgreSQL | Run against the Phase-06 database and sample data.

## Official checklist
- 20 meaningful queries, each with English question, SQL and sample result.
- 5 multi-table JOINs (at least one OUTER JOIN).
- 3 GROUP BY/HAVING.
- 3 subqueries (at least one correlated).
- 2 window-function or CTE queries.
- 2 set-operation queries.
- 3 views: at least one access/security and one reporting view.
- 2 indexes with EXPLAIN output before and after.
Triggers are not required in Phase-07; the project brief places at least 3 triggers in Phase-08.

## Run order in pgAdmin
1. Open pgAdmin and connect to PostgreSQL.
2. Select the database where Phase-06 tables and sample data exist.
3. Open Query Tool.
4. Run `queries/20_SQL_Queries.sql` section by section; inspect each result grid.
5. Run `views/03_Views.sql`; test its three SELECT statements.
6. For each index, run its BEFORE EXPLAIN, save output, create the index, run ANALYZE, then run AFTER EXPLAIN.
7. Save genuine screenshots in `screenshots/execution_evidence/`.

## Sample results
The exact sample result must come from your pgAdmin result grid. Do not invent values or timings. Add a small result table or screenshot for each query in your report. The supplied Phase-06 seed data is synthetic.

## Index performance caution
PostgreSQL may use Seq Scan on a small table even after an index is created. That does not mean the index is broken. Record the real plan and timing; claim improvement only if measured output supports it.
