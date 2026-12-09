# Day 2 – Service Level and daily trends (Excel)

**Time:** about 90–120 min. **Tools:** Excel only. **Commit:** one commit per part, e.g. `Day2 Part A completed`.

## Part 0 – Carry-over fixes from Day 1 (15 min)
1. **Hourly abandon rate (queue 4):** the denominator must be **offered calls**, not handled. Use a calculated field `is_abandoned / call_id`. Expected grand total: **12.88%**.
2. **Peak volume:** chart *offered* calls per hour (`call_id` count), not handled calls. Label the chart "Offered".
3. **ASA:** average wait of **answered** calls only. Add a helper column `wait_answered` (`=IF([@disposition]="Abandoned",0,[@wait_sec])`) and divide its sum by `is_handled`.
4. Update your 3 sentences using the corrected numbers, and compare **peak (9–11) vs off-peak**, not vs the overall average.

## Part A – Service Level by queue (45 min)
**Definition:** Service Level (SL) = calls answered within the target seconds / **offered** calls.

Targets (`queues.csv`):

| queue_id | Queue | Target seconds | Target SL % |
|---|---|---|---|
| 1 | Billing | 20 | 80 |
| 2 | Tech Support | 30 | 80 |
| 3 | Sales | 20 | 80 |
| 4 | Telemedicine Rx | 30 | 75 |

Steps:
1. Put the queues table in a new sheet (or import `queues.csv`).
2. Add a helper column `sla_target_sec` that looks up the target for each row's `queue_id` (INDEX/MATCH or XLOOKUP).
3. Add `answered_in_sla` = 1 if the call was **not abandoned AND** `wait_sec <= sla_target_sec`, else 0.
4. Pivot (inbound only): rows = queue, values = Offered, `answered_in_sla`, and a calculated field `answered_in_sla / call_id` = **Service Level %**.
5. Add a column with the **gap vs target** in percentage points (SL − target).

**Questions**
- Which queues meet their target, and which don't?
- Which queue is furthest from target?
- Does the worst SL queue match the worst abandon-rate queue? Why or why not?

## Part B – Daily trend (45 min)
1. Add a helper column `call_date` (`=INT([@call_datetime])`, formatted as a date).
2. Pivot (inbound only): rows = `call_date`, columns = `queue_id`, value = **abandon rate** (calculated field `is_abandoned / call_id`).
3. Make a **line chart**, one line per queue, April to June.
4. Find the single worst day and its queue. Then investigate it:
   - What happened to offered volume that day compared with a normal day?
   - What happened to wait time?
   - Did other queues move too?
5. Answer: **was this a staffing problem, a volume spike, or something else?** What is your evidence?

## Part C – 3 sentences (same structure as Day 1)
1. **What you found:** with numbers.
2. **A possible cause:** one testable hypothesis.
3. **What you'd check next:** the exact data that would prove or disprove it.

Then add a **"So what?"**: one sentence a supervisor could act on tomorrow.

## Checks before you commit
- Overall SL and the sum of the by-queue offered calls tie out to **46,567**.
- Every percentage has the right denominator (offered for abandon rate and SL, handled for AHT/FCR).
- Charts have titles, axis labels and units.

## Bonus
Add a **weekday** pivot (`=TEXT([@call_datetime],"ddd")`) of abandon rate. Is Monday really worse?
