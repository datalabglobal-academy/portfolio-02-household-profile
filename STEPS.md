# Steps

Keep this page open in your browser while you work in DB Browser. Do the tasks in order, because each one uses the one before.

[Get ready](#get-ready) · [1](#task-1-look-at-the-tables) · [2](#task-2-find-the-problems) · [3](#task-3-make-clean-versions) · [4](#task-4-join-the-tables) · [5](#task-5-use-the-weights) · [6](#task-6-household-size-age-and-sex) · [7](#task-7-school-and-literacy) · [8](#task-8-look-twice) · [9](#task-9-write-for-the-planner) · [10](#task-10-ask-and-answer-your-own-question) · [If something goes wrong](#if-something-goes-wrong)

## Get ready

| Step | Do this | You should see |
| --- | --- | --- |
| a | Install **DB Browser for SQLite** from [sqlitebrowser.org/dl](https://sqlitebrowser.org/dl/). It is free. If you already have it, open it and look under **Help**, then **About**. | Version 3.13 or newer. Older versions can freeze |
| b | On the [project page](https://github.com/datalabglobal-academy/portfolio-02-household-profile), click the green **Code** button, then **Download ZIP**. Unzip the file. On Windows, right-click it and choose **Extract All**. | A normal folder, not a zip file |
| c | In DB Browser, click **Open Database**. Open the `data` folder and choose `households.db`. | Four tables: households, members, regions and strata |
| d | Click the **Execute SQL** tab. In the row of small buttons below it, click the second one, **Open SQL file**, and choose `profile.sql`. | The script, with line numbers on the left |
| e | Type your name and the date at the top. |  |

**How to run a block.** Each block begins with a START line and finishes with an END line. Select everything from START to END with the mouse. Then press **Ctrl+Enter**, or **Cmd+Enter** on a Mac. The result appears below the script.

**How to fill a gap.** Replace the long line `____` with your answer, then run the block again. Some gaps need quotation marks around the word. The step will tell you.

**Save often.** There are two things to save. Click **Save SQL file**, the third small button, to save your script. Click **Write Changes** at the top to save your views in the database.

## Task 1. Look at the tables

| Step | Do this | You should see |
| --- | --- | --- |
| 1a | Run block 1a. | regions 8, strata 14, households 2,172 and members 16,128 rows |
| 1b | Run block 1b. Find the column `hh_weight`. | 44.4 in every row. Each of these households stands for about 44 households in the country |
| 1c | Run block 1c. Look at the column `hh_id`. | Several people have the same number, because they live in the same household. NULL means that nothing was recorded |

## Task 2. Find the problems

| Step | Do this | You should see |
| --- | --- | --- |
| 2a | A household should appear once. In block 2a, fill the gap with a number, so that the query shows the households that appear **more than** once. Run it. | 12 rows, all with 2 in the column `times` |
| 2b | Every person should belong to a household. In block 2b, fill the gap with the word that means empty in SQL. You saw it in step 1c. Run it. | 20 rows |
| 2c | Block 2c puts both lists together. Fill it with the same two answers and run it. | Correct |

## Task 3. Make clean versions

You never change the original tables. You make clean views and use those.

| Step | Do this | You should see |
| --- | --- | --- |
| 3a | Fill the gap with the SQL word that keeps only different rows. It begins with D. Run the block. | Correct, and 2160 households |
| 3b | Keep only people whose household number is **in** the list of households. Fill the gap with that word. Run the block. | Correct, and 16108 people |
| 3c | Write what you did about each problem, and why. Write between the quotation marks. If your sentence has an apostrophe, type it twice. Run the block. | A small table with your own words |

## Task 4. Join the tables

The people are in one table and the areas in another. Now you put them together, once, and use the result in every later task.

| Step | Do this | You should see |
| --- | --- | --- |
| 4a | Run block 4a. It is done for you. It gives every household the name of its area. | 2160 |
| 4b | People and households share one column. You saw it in step 1c. Fill both gaps with its name. Run the block. | Correct, and 16108 people |
| 4c | Run block 4c. It makes the same join with the tables that you did **not** clean. | 16237 rows for 16108 people. The people in the 12 repeated households were counted twice, and SQL gave no warning |

## Task 5. Use the weights

The survey visited many rural households and fewer urban ones. If you count rows, rural areas look bigger than they are. The weights correct this.

| Step | Do this | You should see |
| --- | --- | --- |
| 5a | Read the worked example, then run it. | 39.8 without weights and 56.9 with weights. Most households are urban, but most of the sample is not |
| 5b | Look at the pattern above block 5a. Fill the gaps for household size and school with the name of the weight column. For literacy, fill the first two gaps with the answer that means a person can read and write, in single quotation marks. Fill the last gap with the name of the column. | Correct |
| 5c | Run block 5c. | Four rows. The average household has 7.07 people with weights, not 7.46 |

## Task 6. Household size, age and sex

| Step | Do this | You should see |
| --- | --- | --- |
| 6a | The part for The Gambia is done for you. The first part needs the same calculation for each area. Fill the first two gaps with the two columns that you multiply. Fill the last gap with the column that holds the name of the area. | Correct |
| 6b | Fill the gaps with the ages in the column names. For example, `pct_15_64` means from 15 to 64. For the last gap, type the sex as it appears in the table, in single quotation marks. | Correct |
| 6c | Run block 6c. | Nine rows. The Gambia is last, with 7.07 people in an average household |
| 6d | Run block 6d. | The Gambia: 50.1% are under 15. In every row, the three age groups add up to about 100 |

## Task 7. School and literacy

| Step | Do this | You should see |
| --- | --- | --- |
| 7a | Look at how school is calculated. Fill both gaps with the name of the column for literacy. | Correct |
| 7b | Number 1 is the area with the **highest** percentage. Read the comment above the query, then fill both gaps with the right word. | Correct |
| 7c | Run block 7c. Which area has the lowest literacy rate? | Eight areas, with Kanifing first |

## Task 8. Look twice

The planner wants to know where to run literacy classes. The ranking seems to give the answer. But a percentage does not say how many people it stands for.

| Step | Do this | You should see |
| --- | --- | --- |
| 8a | Count the people who **cannot** read and write. Fill the first gap with their answer, in single quotation marks. Fill the second with the weight column. Fill the third so that the largest number comes first. | Correct |
| 8b | Run block 8b. Compare it with your ranking in 7c. | The two lists are not in the same order. Ignore the .0 at the end of the numbers |
| 8c | Write what the percentage hides, and what you would tell the planner. Run the block. | Your own words in a table |

## Task 9. Write for the planner

| Step | Do this | You should see |
| --- | --- | --- |
| 9a | Run block 8b again. Click the small button **Save the results view**, then **Export to CSV**. Click **Save** and choose the `outputs` folder. | A new file in the folder. Its name ends in .csv |
| 9b | Open the file in Excel. Select the names of the areas. Hold Ctrl (Cmd on a Mac) and select the numbers in `people_not_literate`. Click **Insert** and choose a bar chart. | A chart with eight bars |
| 9c | Give the chart a title that says what it shows. | A sentence with a finding, not a label |
| 9d | Right-click the edge of the chart and choose **Save as Picture**. Name it `chart.png` and save it in the `outputs` folder. | `chart.png` in the folder |
| 9e | Open `outputs/planner_note.md` in Notepad, or TextEdit on a Mac. Write three sentences: where should literacy classes go, which area has the smallest share of children in school, and what should the planner be careful about? | A planner can understand it without seeing any SQL. Each of the first two sentences has a figure |

## Task 10. Ask and answer your own question

| Step | Do this | You should see |
| --- | --- | --- |
| 10a | Practise first. Are households headed by women smaller? Fill the gap so that you get one row for each sex of the household head. Run the block. | Female 7.02 and Male 7.08. There is almost no difference, and that is an answer too |
| 10b | Now choose your own question. Copy a query from above, put it in place of the gap, and change it. Ideas: compare men and women, or urban and rural areas (`residence`). Use the weights. | A small table that answers your question. Do not hand in the practice example |
| 10c | Write your question, your answer with the figures, and one thing that makes the answer less certain. Run the block. | Your own words in a table |

## Before you hand in

1. Click **Save SQL file**, then **Write Changes**.
2. Click an empty place in the script, so that nothing is selected. Press Ctrl+Enter (Cmd+Enter on a Mac) to run everything.
3. The message below should say **Execution finished without errors**. If not, there is still a gap or a mistake. The message shows the line.

## If something goes wrong

| Message | What it means |
| --- | --- |
| no such column: ____ | There is still a gap in this block, or in a view that it uses |
| no such column, followed by a word | A spelling mistake, or a word that needs single quotation marks |
| no such table | You have not run an earlier block. Start again from Task 2 and run each block in order |
| near "...": syntax error | A gap, a comma, a bracket or a quotation mark is missing. Look just before the word in the message |
| Not right yet | The query runs, but the answer is wrong. Read the step again |
| DB Browser stops answering | Close it and open it again. Make sure you have version 3.13 or newer |
