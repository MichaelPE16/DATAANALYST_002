# Day 1 – Know the data, then first numbers (Excel)

**Time:** about 90 min. **Tools:** Excel only.

## Part A – Understand (20 min)
1. Open `calls_five9.csv` in Excel (Data > From Text/CSV). Convert to a Table (Ctrl+T), name it `tblCalls`.
2. Answer in writing: What is the grain? What does an empty `agent_id` mean? Why is `csat_score` often empty?
3. Read `00_START_HERE.md`, KPI section. Tell me in your own words the difference between Offered and Handled.

## Part B – Your first KPI table (50 min)
Build one sheet with these for the **whole period**, inbound only (`direction = Inbound`), using formulas (COUNTIFS / SUMIFS / AVERAGEIFS), not pivots:
- Offered, Handled (Handled + Transferred), Abandoned, Abandon rate %
- AHT in minutes (talk + hold + acw, over handled)
- Average wait (ASA) of handled calls, in seconds
- FCR %, average CSAT

Then repeat the same table **by queue** (4 rows) using a PivotTable. Both must tie out.

## Part C – Insight (20 min)
- Which queue has the worst abandon rate, and what is its peak hour? (Add `=HOUR([@call_datetime])` as a helper column.)
- Write 3 sentences: what you found, a possible cause, and what you'd check next.

## Send me
Screenshot of your KPI table + your 3 sentences + any step that confused you. I will check your numbers.

## Bonus
Add `=TEXT([@call_datetime],"ddd")` and find which weekday is busiest.
