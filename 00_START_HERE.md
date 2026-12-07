# Call Center Analyst Academy

Synthetic data modeled on **Five9** (call log) and a **workforce app** (schedules, attendance, agent states).
Period: Apr 1 – Jun 30, 2022 · 30 agents · 3 teams · 5 queues · 64,300 calls.

## Files
| File | Source it mimics | Grain (1 row =) |
|---|---|---|
| calls_five9.csv | Five9 call log | one call |
| agent_states_wfm.csv | Workforce app, agent state report | agent x day (minutes per state) |
| schedule_attendance_wfm.csv | Workforce app, schedule/adherence | agent x workday |
| qa_scores.csv | QA evaluations | one evaluated call |
| agents.csv / queues.csv | Dimensions | agent / queue |
| calls_five9_RAW_messy.csv | Dirty export (Apr 1–3) | for the cleaning exercise |

Column notes: `wait_sec` = time in queue before answer or abandon. `acw_sec` = after-call work.
Handle time (AHT) = talk + hold + acw. Outbound calls have `queue_id = 5` and no wait.

## Roadmap (about 6 weeks, 1 task per day)
| Phase | Days | Skills | Deliverable |
|---|---|---|---|
| 0. Domain | 1–2 | KPIs, how a call flows, Five9 vs WFM data | KPI cheat sheet in your words |
| 1. Excel | 3–7 | Cleaning, pivots, SUMIFS, SLA, charts | Daily/weekly KPI workbook |
| 2. SQL | 8–17 | JOINs, GROUP BY, CTEs, window functions | 20 solved queries in a .sql file |
| 3. Power BI | 18–25 | Model, DAX, date table, drill-through | Executive + Agent + Staffing pages |
| 4. Insights | 26–32 | Root cause, staffing vs process, storytelling | 2-minute findings briefing |
| 5. Advanced | 33–42 | Erlang C, forecasting, anomaly detection, Python, QA/CSAT drivers | Staffing model + forecast |

## Rules of the game
- Submit answers (numbers + SQL/screenshots) and I give feedback like a manager.
- Every task ends with **"So what?"**: one sentence a supervisor could act on.
- Different tools must tie out. If Excel, SQL and Power BI disagree, find out why before moving on.

## KPI cheat sheet (learn these cold)
- **Offered** = all inbound calls that entered a queue. **Handled** = answered by an agent. **Abandoned** = caller hung up in queue.
- **Abandon rate** = Abandoned / Offered. Many centers ignore abandons under 5 seconds; yours does not (yet).
- **Service Level (SL)** = % of offered calls answered within the queue's target seconds (see queues.csv).
- **ASA** = average wait of answered calls. **AHT** = (talk + hold + ACW) / handled calls.
- **FCR** = first_call_resolved / handled. **CSAT** = average of surveyed calls only (about 35% respond, so mind sample size).
- **Occupancy** = (on_call + acw) / (on_call + acw + ready). **Utilization** = (on_call + acw) / login time.
- **Adherence/Attendance** = logged_in / scheduled; **Shrinkage** = non-productive time (breaks, training, absence).
