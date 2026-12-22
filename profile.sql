-- =====================================================================
-- Project 2: Who lives in our households?
-- Data Lab Global, Data Literacy Academy
-- The data are synthetic and are not official statistics.
--
-- Name:
-- Date:
-- AI tools used, and for what:
-- =====================================================================
--
-- HOW TO USE THIS SCRIPT (DB Browser for SQLite)
--   1. Open data/households.db.  Then open this file on the "Execute SQL" tab.
--   2. Select one block at a time and run it (Ctrl+Enter, or Cmd+Enter on a Mac).
--   3. Replace each "YOUR QUERY" part. Remove the two dashes in front of the lines.
--   4. Keep the view names and column names exactly as given, or it cannot be marked.
--   5. Finish by running the whole script from top to bottom.
--
-- A VIEW is a saved query. Once made, you can use it like a table.


-- ---------------------------------------------------------------------
-- LOOK FIRST. How do the four tables link?
--   regions  1 --- many  strata  1 --- many  households  1 --- many  members
-- ---------------------------------------------------------------------
SELECT * FROM regions;
SELECT * FROM strata;
SELECT * FROM households LIMIT 10;
SELECT * FROM members    LIMIT 10;


-- ---------------------------------------------------------------------
-- WORKED EXAMPLE. What share of households is urban?
-- Each household stands for hh_weight households, so we add up weights
-- instead of counting rows. Compare the two answers.
-- ---------------------------------------------------------------------
SELECT ROUND(100.0 * SUM(s.residence = 'Urban') / COUNT(*), 1)                          AS unweighted,
       ROUND(100.0 * SUM(CASE WHEN s.residence = 'Urban' THEN h.hh_weight ELSE 0 END)
                   / SUM(h.hh_weight), 1)                                               AS weighted
FROM   households h
JOIN   strata     s ON s.stratum_id = h.stratum_id;


-- ---------------------------------------------------------------------
-- TASK 1. Find the problems.
--   a) Households that appear more than once.
--      Hint: GROUP BY hh_id HAVING COUNT(*) > 1
--   b) People whose household does not exist.
--      Hint: LEFT JOIN members to households, then look for NULL
-- Columns: problem ('duplicate household' or 'person without household'),
--          record_id (hh_id for a household, person_id for a person)
-- Join the two lists with UNION ALL. List each household once.
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q1_problems;
-- CREATE VIEW q1_problems AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 2. Make clean versions, without changing the original tables.
--   clean_households: each household once          (hint: SELECT DISTINCT)
--   clean_members:    only people in a household that exists
-- Use these two views, not the original tables, in every task below.
-- Check: how many rows does each have? Does a join between them give one
-- row for each person?
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS clean_households;
-- CREATE VIEW clean_households AS
-- YOUR QUERY

DROP VIEW IF EXISTS clean_members;
-- CREATE VIEW clean_members AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 3. Household size by LGA.  8 rows, plus one named 'The Gambia'.
-- Columns: lga_name, households_sampled, households_estimated, average_size
--   households_estimated = sum of the weights
--   average_size         = weighted average of hh_size
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q3_household_size;
-- CREATE VIEW q3_household_size AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 4. Age and sex by LGA.  8 rows, plus 'The Gambia'. All weighted.
-- Columns: lga_name, pct_0_14, pct_15_64, pct_65_plus, pct_female
-- A person has the weight of his or her household.
-- Check: the three age groups add up to 100.
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q4_age_sex;
-- CREATE VIEW q4_age_sex AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 5. School and literacy by LGA.  8 rows, plus 'The Gambia'. Weighted.
-- Columns: lga_name, pct_attending_school, pct_literate
-- These questions were not asked of everyone. Divide only by the people
-- who were asked, so leave out the empty (NULL) answers.
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q5_school_literacy;
-- CREATE VIEW q5_school_literacy AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 6. What do the weights change?  4 rows, for the whole country.
-- Columns: indicator, unweighted, weighted
-- Use these names: 'urban households %', 'average household size',
--                  'attending school %', 'literate %'
-- Then explain in your note why the two columns differ.
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q6_weights;
-- CREATE VIEW q6_weights AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 7. Rank the 8 LGAs, 1 = highest. Leave out 'The Gambia'.
-- Columns: lga_name, pct_literate, rank_literate,
--          pct_attending_school, rank_attending
-- Hint: RANK() OVER (ORDER BY pct_literate DESC). Build it on q5.
-- ---------------------------------------------------------------------
DROP VIEW IF EXISTS q7_ranking;
-- CREATE VIEW q7_ranking AS
-- YOUR QUERY


-- ---------------------------------------------------------------------
-- TASK 8. Your own question. Write it here, then answer it.
-- For example: are households headed by women smaller?
-- ---------------------------------------------------------------------
