-- You won't need these until Phase 2 (Day 8+). Use them later to check your own work.
USE callcenter_analytics;

-- Example 1: daily inbound KPIs
SELECT DATE(call_datetime) AS d,
       COUNT(*) AS offered,
       SUM(disposition <> 'Abandoned') AS handled,
       ROUND(100 * SUM(disposition = 'Abandoned') / COUNT(*), 1) AS abandon_pct
FROM calls
WHERE direction = 'Inbound'
GROUP BY DATE(call_datetime)
ORDER BY d;

-- Example 2: service level by queue (answered within target / offered)
SELECT q.queue_name,
       ROUND(100 * SUM(c.disposition <> 'Abandoned' AND c.wait_sec <= q.sla_target_sec) / COUNT(*), 1) AS service_level_pct,
       q.sla_target_pct AS target_pct
FROM calls c JOIN queues q USING (queue_id)
WHERE c.direction = 'Inbound'
GROUP BY q.queue_name, q.sla_target_pct;

-- Example 3: AHT by agent with ranking (window function)
SELECT a.agent_name, a.team,
       ROUND(AVG(c.talk_sec + c.hold_sec + c.acw_sec)/60, 2) AS aht_min,
       RANK() OVER (ORDER BY AVG(c.talk_sec + c.hold_sec + c.acw_sec) DESC) AS slowest_rank
FROM calls c JOIN agents a USING (agent_id)
WHERE c.disposition IN ('Handled','Transferred') AND c.direction = 'Inbound'
GROUP BY a.agent_id, a.agent_name, a.team;



