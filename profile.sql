-- =====================================================================
-- Project 2: Who lives in our households?
-- Data Lab Global, Data Literacy Academy
-- The data are synthetic and are not official statistics.
--
-- Name:
-- Date:
-- AI tools used, and for what:
-- =====================================================================
-- Follow the steps in STEPS.md. Start with Task 1.
--   * Replace each gap ____ with a word, a name or a number.
--   * Select one block, from its START line to its END line, and run it:
--     Ctrl+Enter on Windows, Cmd+Enter on a Mac.
--   * Do not change the parts marked CHECK, or the names of the views.
-- A VIEW is a saved query. Once made, you can use it like a table.


-- ==================== TASK 1. Look at the tables =====================

-- START 1a
SELECT 'regions' AS table_name, COUNT(*) AS number_of_rows FROM regions
UNION ALL SELECT 'strata',     COUNT(*) FROM strata
UNION ALL SELECT 'households', COUNT(*) FROM households
UNION ALL SELECT 'members',    COUNT(*) FROM members;
-- END 1a

-- START 1b
SELECT * FROM households LIMIT 10;
-- END 1b

-- START 1c
SELECT * FROM members LIMIT 10;
-- END 1c


-- ==================== TASK 2. Find the problems ======================

-- START 2a. Households that appear more than once
SELECT   hh_id, COUNT(*) AS times
FROM     households
GROUP BY hh_id
HAVING   COUNT(*) > ____;
-- END 2a

-- START 2b. People whose household is not in the households table.
-- LEFT JOIN keeps every person. If no household matches, h.hh_id is empty.
SELECT    m.person_id, m.hh_id
FROM      members m
LEFT JOIN households h ON h.hh_id = m.hh_id
WHERE     h.hh_id IS ____;
-- END 2b

-- START 2c. Both lists together, saved as a view. Fill the same two gaps.
DROP VIEW IF EXISTS q2_problems;
CREATE VIEW q2_problems AS
SELECT   'duplicate household' AS problem, hh_id AS record_id
FROM     households
GROUP BY hh_id
HAVING   COUNT(*) > ____
UNION ALL
SELECT    'person without household', m.person_id
FROM      members m
LEFT JOIN households h ON h.hh_id = m.hh_id
WHERE     h.hh_id IS ____;
-- CHECK
SELECT CASE WHEN SUM(problem = 'duplicate household') = 12
             AND SUM(problem = 'person without household') = 20
             AND COUNT(*) = 32
            THEN 'Correct' ELSE 'Not right yet' END AS task_2 FROM q2_problems;
-- END 2c


-- ================= TASK 3. Make clean versions =======================
-- The original tables stay as they are.

-- START 3a. Each household once. Which word removes repeated rows?
DROP VIEW IF EXISTS clean_households;
CREATE VIEW clean_households AS
SELECT ____ * FROM households;
-- CHECK
SELECT CASE WHEN COUNT(*) = 2160 AND COUNT(DISTINCT hh_id) = 2160
            THEN 'Correct' ELSE 'Not right yet' END AS task_3a,
       COUNT(*) AS households FROM clean_households;
-- END 3a

-- START 3b. Only people whose household exists
DROP VIEW IF EXISTS clean_members;
CREATE VIEW clean_members AS
SELECT * FROM members
WHERE  hh_id ____ (SELECT hh_id FROM households);
-- CHECK
SELECT CASE WHEN COUNT(*) = 16108 THEN 'Correct' ELSE 'Not right yet' END AS task_3b,
       COUNT(*) AS people FROM clean_members;
-- END 3b

-- START 3c. My notes. Write inside the quotation marks. For ' write ''
DROP VIEW IF EXISTS q3_notes;
CREATE VIEW q3_notes AS
SELECT 'Repeated households' AS problem,
       '' AS what_i_did,
       '' AS why
UNION ALL
SELECT 'People without a household',
       '',
       '';
SELECT * FROM q3_notes;
-- END 3c


-- ================= TASK 4. Join the tables once ======================

-- START 4a. One row for each household, with its area. Done for you.
DROP VIEW IF EXISTS homes;
CREATE VIEW homes AS
SELECT r.lga_name, s.residence, h.*
FROM   clean_households h
JOIN   strata  s ON s.stratum_id = h.stratum_id
JOIN   regions r ON r.region_id  = s.region_id;
SELECT COUNT(*) AS households FROM homes;
-- END 4a

-- START 4b. One row for each person, with the household and the area.
-- Which column do the people and the households share?
DROP VIEW IF EXISTS people;
CREATE VIEW people AS
SELECT h.lga_name, h.residence, h.hh_weight, h.hh_size, h.head_sex, m.*
FROM   clean_members m
JOIN   homes h ON h.____ = m.____;
-- CHECK
SELECT CASE WHEN COUNT(*) = 16108 AND COUNT(DISTINCT person_id) = 16108
            THEN 'Correct' ELSE 'Not right yet' END AS task_4,
       COUNT(*) AS people FROM people;
-- END 4b

-- START 4c. What happens without cleaning? Done for you.
SELECT COUNT(*) AS rows_after_join, COUNT(DISTINCT m.person_id) AS real_people
FROM   members m
JOIN   households h ON h.hh_id = m.hh_id;
-- END 4c


-- ===================== TASK 5. Use the weights =======================
-- The survey did not choose the same share of households everywhere.
-- hh_weight says how many households in the country each one stands for.
-- So we add up the weights instead of counting rows.
--
-- The pattern for a percentage:
--   without weights   100.0 * SUM(condition) / COUNT(*)
--   with weights      100.0 * SUM((condition) * hh_weight) / SUM(hh_weight)
-- In SQLite a condition is 1 when true and 0 when false. In other databases,
-- write CASE WHEN condition THEN 1 ELSE 0 END.

-- START 5a. Worked example
SELECT ROUND(100.0 * SUM(residence = 'Urban') / COUNT(*), 1)                      AS unweighted,
       ROUND(100.0 * SUM((residence = 'Urban') * hh_weight) / SUM(hh_weight), 1)  AS weighted
FROM   homes;
-- END 5a

-- START 5b. Four results, with and without weights
DROP VIEW IF EXISTS q5_weights;
CREATE VIEW q5_weights AS
SELECT 'urban households %' AS indicator,
       ROUND(100.0 * SUM(residence = 'Urban') / COUNT(*), 1) AS unweighted,
       ROUND(100.0 * SUM((residence = 'Urban') * hh_weight) / SUM(hh_weight), 1) AS weighted
FROM   homes
UNION ALL
SELECT 'average household size',
       ROUND(AVG(hh_size), 2),
       ROUND(SUM(hh_size * ____) / SUM(____), 2)
FROM   homes
UNION ALL
SELECT 'attending school %',
       ROUND(100.0 * SUM(attends_school = 'Yes') / COUNT(*), 1),
       ROUND(100.0 * SUM((attends_school = 'Yes') * ____) / SUM(____), 1)
FROM   people
WHERE  attends_school IS NOT NULL     -- only the people who were asked
UNION ALL
SELECT 'literate %',
       ROUND(100.0 * SUM(literate = ____) / COUNT(*), 1),
       ROUND(100.0 * SUM((literate = ____) * hh_weight) / SUM(hh_weight), 1)
FROM   people
WHERE  ____ IS NOT NULL;
-- CHECK
SELECT CASE WHEN COUNT(*) = 4 AND ABS(SUM(unweighted) - 171.26) < 0.05 AND ABS(SUM(weighted) - 195.97) < 0.05
            THEN 'Correct' ELSE 'Not right yet' END AS task_5 FROM q5_weights;
-- END 5b

-- START 5c. See the results
SELECT * FROM q5_weights;
-- END 5c


-- =============== TASK 6. Household size, age and sex =================
-- The last row, The Gambia, is done for you. Complete the part for the areas.

-- START 6a
DROP VIEW IF EXISTS q6_household_size;
CREATE VIEW q6_household_size AS
SELECT   lga_name,
         COUNT(*)              AS households_sampled,
         ROUND(SUM(hh_weight)) AS households_estimated,
         ROUND(SUM(____ * ____) / SUM(hh_weight), 2) AS average_size
FROM     homes
GROUP BY ____
UNION ALL
SELECT 'The Gambia', COUNT(*), ROUND(SUM(hh_weight)),
       ROUND(SUM(hh_size * hh_weight) / SUM(hh_weight), 2)
FROM   homes;
-- CHECK
SELECT CASE WHEN COUNT(*) = 9 AND SUM(households_sampled) = 4320 AND ABS(SUM(average_size) - 65.94) < 0.02
            THEN 'Correct' ELSE 'Not right yet' END AS task_6a FROM q6_household_size;
-- END 6a

-- START 6b. The first age group is done for you
DROP VIEW IF EXISTS q6_age_sex;
CREATE VIEW q6_age_sex AS
SELECT   lga_name,
         ROUND(100.0 * SUM((age < 15) * hh_weight) / SUM(hh_weight), 1) AS pct_0_14,
         ROUND(100.0 * SUM((age BETWEEN ____ AND ____) * hh_weight) / SUM(hh_weight), 1) AS pct_15_64,
         ROUND(100.0 * SUM((age >= ____) * hh_weight) / SUM(hh_weight), 1) AS pct_65_plus,
         ROUND(100.0 * SUM((sex = ____) * hh_weight) / SUM(hh_weight), 1) AS pct_female
FROM     people
GROUP BY lga_name
UNION ALL
SELECT   'The Gambia',
         ROUND(100.0 * SUM((age < 15) * hh_weight) / SUM(hh_weight), 1),
         ROUND(100.0 * SUM((age BETWEEN 15 AND 64) * hh_weight) / SUM(hh_weight), 1),
         ROUND(100.0 * SUM((age >= 65) * hh_weight) / SUM(hh_weight), 1),
         ROUND(100.0 * SUM((sex = 'Female') * hh_weight) / SUM(hh_weight), 1)
FROM     people;
-- CHECK
SELECT CASE WHEN COUNT(*) = 9 AND ABS(SUM(pct_15_64) - 432.9) < 0.05 AND ABS(SUM(pct_65_plus) - 13.5) < 0.05
             AND ABS(SUM(pct_female) - 453.4) < 0.05
            THEN 'Correct' ELSE 'Not right yet' END AS task_6b FROM q6_age_sex;
-- END 6b

-- START 6c. See the first table
SELECT * FROM q6_household_size;
-- END 6c

-- START 6d. See the second table
SELECT * FROM q6_age_sex;
-- END 6d


-- ================== TASK 7. School and literacy ======================
-- Children aged 6 to 17 were asked about school. People aged 15 and over
-- were asked if they can read and write. Divide only by those who were asked.

-- START 7a. School is done for you. Do the same for literacy.
DROP VIEW IF EXISTS q7_school_literacy;
CREATE VIEW q7_school_literacy AS
SELECT   lga_name,
         ROUND(100.0 * SUM((attends_school = 'Yes') * hh_weight)
                     / SUM((attends_school IS NOT NULL) * hh_weight), 1) AS pct_attending_school,
         ROUND(100.0 * SUM((____ = 'Yes') * hh_weight)
                     / SUM((____ IS NOT NULL) * hh_weight), 1) AS pct_literate
FROM     people
GROUP BY lga_name
UNION ALL
SELECT   'The Gambia',
         ROUND(100.0 * SUM((attends_school = 'Yes') * hh_weight)
                     / SUM((attends_school IS NOT NULL) * hh_weight), 1),
         ROUND(100.0 * SUM((literate = 'Yes') * hh_weight)
                     / SUM((literate IS NOT NULL) * hh_weight), 1)
FROM     people;
-- CHECK
SELECT CASE WHEN COUNT(*) = 9 AND ABS(SUM(pct_literate) - 481.1) < 0.05
            THEN 'Correct' ELSE 'Not right yet' END AS task_7a FROM q7_school_literacy;
-- END 7a

-- START 7b. Rank the eight areas. The highest percentage gets number 1.
-- ASC means lowest first. DESC means highest first.
DROP VIEW IF EXISTS q7_ranking;
CREATE VIEW q7_ranking AS
SELECT   lga_name,
         pct_literate,
         RANK() OVER (ORDER BY pct_literate ____) AS rank_literate,
         pct_attending_school,
         RANK() OVER (ORDER BY pct_attending_school ____) AS rank_attending
FROM     q7_school_literacy
WHERE    lga_name <> 'The Gambia'
ORDER BY rank_literate;
-- CHECK
SELECT CASE WHEN COUNT(*) = 8 AND SUM(rank_literate * pct_literate) < 1800
             AND SUM(rank_attending * pct_attending_school) < 2650
            THEN 'Correct' ELSE 'Not right yet' END AS task_7b FROM q7_ranking;
-- END 7b

-- START 7c. See the ranking
SELECT * FROM q7_ranking;
-- END 7c


-- ======================= TASK 8. Look twice ==========================
-- A percentage does not say how many people it stands for.

-- START 8a. How many people aged 15 and over cannot read and write?
-- Adding up the weights gives the number of people in the country.
DROP VIEW IF EXISTS q8_not_literate;
CREATE VIEW q8_not_literate AS
SELECT   lga_name,
         ROUND(100.0 * SUM((literate = 'Yes') * hh_weight)
                     / SUM((literate IS NOT NULL) * hh_weight), 1) AS pct_literate,
         ROUND(SUM((literate = ____) * ____)) AS people_not_literate
FROM     people
GROUP BY lga_name
ORDER BY people_not_literate ____;
-- CHECK
SELECT CASE WHEN COUNT(*) = 8 AND ABS(SUM(people_not_literate) - 496426) < 50
             AND (SELECT people_not_literate FROM q8_not_literate LIMIT 1) = MAX(people_not_literate)
            THEN 'Correct' ELSE 'Not right yet' END AS task_8 FROM q8_not_literate;
-- END 8a

-- START 8b. See the numbers. Compare them with your ranking in Task 7.
SELECT * FROM q8_not_literate;
-- END 8b

-- START 8c. My finding. Write inside the quotation marks. For ' write ''
DROP VIEW IF EXISTS q8_finding;
CREATE VIEW q8_finding AS
SELECT '' AS what_does_the_percentage_hide,
       '' AS what_would_you_tell_the_planner;
SELECT * FROM q8_finding;
-- END 8c


-- ==================== TASK 9. Write for the planner ==================
-- See STEPS.md. Your three sentences and chart go in the outputs folder.


-- ==================== TASK 10. My own question =======================

-- START 10a. Practice: are households headed by women smaller?
SELECT   head_sex,
         COUNT(*) AS households_sampled,
         ROUND(SUM(hh_size * hh_weight) / SUM(hh_weight), 2) AS average_size
FROM     homes
GROUP BY ____;
-- END 10a

-- START 10b. My question. Copy a query from above and change it.
DROP VIEW IF EXISTS q10_my_question;
CREATE VIEW q10_my_question AS
____;
SELECT * FROM q10_my_question;
-- END 10b

-- START 10c. Write inside the quotation marks. For ' write ''
DROP VIEW IF EXISTS q10_answer;
CREATE VIEW q10_answer AS
SELECT '' AS my_question,
       '' AS my_answer_with_figures,
       '' AS what_makes_it_less_certain;
SELECT * FROM q10_answer;
-- END 10c
