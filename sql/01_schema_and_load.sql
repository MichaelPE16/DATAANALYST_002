-- MySQL 8 | Run in MySQL Workbench. Edit the path in each LOAD DATA line.
-- If LOAD DATA is blocked:  SET GLOBAL local_infile = 1;  and enable "OPT_LOCAL_INFILE=1" in the connection (Advanced tab).
-- Alternative: Workbench > right-click table > Table Data Import Wizard.

CREATE DATABASE IF NOT EXISTS callcenter_analytics;
USE callcenter_analytics;

DROP TABLE IF EXISTS qa_scores, agent_states, schedule_attendance, calls, agents, queues;

CREATE TABLE queues (
  queue_id INT PRIMARY KEY, queue_name VARCHAR(40), direction VARCHAR(10),
  sla_target_sec INT, sla_target_pct INT);

CREATE TABLE agents (
  agent_id INT PRIMARY KEY, agent_name VARCHAR(60), team VARCHAR(20), supervisor VARCHAR(40),
  primary_queue_id INT, hire_date DATE, shift VARCHAR(15), tenure_months_at_2022_04_01 INT,
  FOREIGN KEY (primary_queue_id) REFERENCES queues(queue_id));

CREATE TABLE calls (
  call_id INT PRIMARY KEY, call_datetime DATETIME, direction VARCHAR(10), queue_id INT,
  agent_id INT NULL, disposition VARCHAR(20), wait_sec INT, talk_sec INT, hold_sec INT, acw_sec INT,
  transferred TINYINT, first_call_resolved TINYINT, csat_score TINYINT NULL,
  INDEX (call_datetime), INDEX (agent_id), INDEX (queue_id));

CREATE TABLE schedule_attendance (
  work_date DATE, agent_id INT, shift VARCHAR(15), scheduled_min INT, logged_in_min INT,
  late_min INT, attendance_status VARCHAR(15), PRIMARY KEY (work_date, agent_id));

CREATE TABLE agent_states (
  work_date DATE, agent_id INT, login_min INT, on_call_min INT, acw_min INT, ready_min INT,
  break_min INT, lunch_min INT, training_min INT, coaching_min INT, PRIMARY KEY (work_date, agent_id));

CREATE TABLE qa_scores (
  qa_id INT PRIMARY KEY, call_id INT, agent_id INT, evaluator VARCHAR(20), qa_score INT);

LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/queues.csv' INTO TABLE queues
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/agents.csv' INTO TABLE agents
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/calls_five9.csv' INTO TABLE calls
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS
  (call_id, call_datetime, direction, queue_id, @agent, disposition, wait_sec, talk_sec, hold_sec, acw_sec,
   transferred, first_call_resolved, @csat)
  SET agent_id = NULLIF(@agent,''), csat_score = NULLIF(@csat,'');
LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/schedule_attendance_wfm.csv' INTO TABLE schedule_attendance
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/agent_states_wfm.csv' INTO TABLE agent_states
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;
LOAD DATA LOCAL INFILE 'C:\Users\Mike\Desktop\TODO\Practicas\data/qa_scores.csv' INTO TABLE qa_scores
  FIELDS TERMINATED BY ',' ENCLOSED BY '"' LINES TERMINATED BY '\n' IGNORE 1 ROWS;

-- Sanity check (expected: calls 64300, agents 30, queues 5, schedule 1950, states 1880, qa 1800)
SELECT 'calls', COUNT(*) FROM calls UNION ALL SELECT 'agents', COUNT(*) FROM agents
UNION ALL SELECT 'queues', COUNT(*) FROM queues UNION ALL SELECT 'schedule', COUNT(*) FROM schedule_attendance
UNION ALL SELECT 'states', COUNT(*) FROM agent_states UNION ALL SELECT 'qa', COUNT(*) FROM qa_scores;
