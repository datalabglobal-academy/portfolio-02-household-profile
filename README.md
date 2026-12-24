# Project 2: Who lives in our households?

Use SQL to turn a household survey into a short profile of the country and its eight LGAs.

**Data Lab Global · Data Literacy Academy · Portfolio track**

> **The data are synthetic.** They imitate Gambian patterns, but no real household is in them. They are not official statistics and must not be quoted as such.

## The situation

A planner is deciding where to build schools and run literacy classes. She asks: *who lives in our households, and how do the LGAs differ?*

The answer is in a database with four linked tables. Two things stand in the way. **Some records are wrong**, and **the survey did not sample every area equally**. If you ignore either one, you will describe a different country.

## The data

`data/households.db` is a database with four tables. `data/codebook.csv` explains every column.

| Table | One row is | Rows |
| --- | --- | --- |
| `regions` | an LGA | 8 |
| `strata` | the urban or rural part of an LGA | 14 |
| `households` | a household | 2,172 |
| `members` | a person | 16,128 |

```
regions  1 ── many  strata  1 ── many  households  1 ── many  members
        region_id          stratum_id             hh_id
```

These figures differ from those in the other projects, because this is a different survey.

## What you need

- **DB Browser for SQLite**, version 3.13 or newer. It is free for Windows, Mac and Linux: [sqlitebrowser.org/dl](https://sqlitebrowser.org/dl/)
- **Excel**, for one chart

You need a little SQL: `SELECT`, `WHERE`, `GROUP BY` and `JOIN`. You do not have to write long queries. The script gives you the queries with gaps, and you fill them in.

## How to start

**Open [STEPS.md](STEPS.md) and follow it.** For each step it tells you what to do and what you should see. The script `profile.sql` checks your answers and says **Correct** or **Not right yet**.

## Your ten tasks

1. Look at the tables.
2. Find the problems: repeated households, and people without a household.
3. Make clean versions, and write down what you did.
4. Join the tables.
5. Use the weights.
6. Compare household size, age and sex between areas.
7. Compare school and literacy, and rank the areas.
8. Look twice at the ranking.
9. Write three sentences for the planner, with one chart.
10. Ask and answer your own question.

## What to hand in

- [ ] `profile.sql`, with every gap filled, which runs from top to bottom without errors
- [ ] `outputs/planner_note.md`, with three sentences
- [ ] `outputs/chart.png`

## How it is marked

| Criterion | Marks |
| --- | --- |
| Correct results | 30 |
| Data quality | 20 |
| Reproducibility | 20 |
| Communication | 20 |
| Your own question | 10 |

## Before you publish your copy

- Rewrite this README in your own words: question, data, method, findings and limits.
- Keep the note that the data are synthetic.
- Say where you used AI tools, and be ready to explain every line of code.

## Licence

© 2026 Lamin L. Dibba, Data Lab Global. Free to use and adapt with credit, but not for commercial purposes, under [CC BY-NC 4.0](LICENSE.md). Keep the licence file and the credit in your copy. The work you add is your own.

Questions: [datalabglobal2023@gmail.com](mailto:datalabglobal2023@gmail.com)
