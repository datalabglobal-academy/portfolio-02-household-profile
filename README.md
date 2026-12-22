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

**DB Browser for SQLite**, which is free for Windows, Mac and Linux: [sqlitebrowser.org](https://sqlitebrowser.org)

## How to start

1. Click the green **Code** button above, then **Download ZIP**. Unzip the file.
2. In DB Browser, choose **Open Database** and pick `data/households.db`.
3. Go to the **Execute SQL** tab and open `profile.sql`.
4. Select one block at a time and run it. Begin with the worked example.
5. Save your script often. Click **Write Changes** to keep your views in the database.

## Your tasks

The script `profile.sql` guides you through each one.

1. **Find the problems:** households entered more than once, and people whose household does not exist.
2. **Make clean versions** without changing the original tables.
3. **Household size** by LGA.
4. **Age and sex** by LGA.
5. **School attendance and literacy** by LGA.
6. **Weighted and unweighted results** side by side, with an explanation of the difference.
7. **Rank the LGAs** on two indicators.
8. **Your own question.**

Then write a two-page note in `outputs/household_note.md`, with one table and one chart. To make the chart, copy a result into Excel or export it from DB Browser as a CSV file.

**Check yourself:** 57% of households are urban when you use the weights, but only 40% when you do not.

## What to hand in

- [ ] `profile.sql`, which runs from top to bottom without errors
- [ ] `outputs/household_note.md`, two pages at most, with one table and one chart

**Before you hand in,** open a fresh copy of `households.db` and run your whole script once. Your trainer will do the same.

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
