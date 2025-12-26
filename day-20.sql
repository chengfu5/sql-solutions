-- SQL Advent Calendar - Day 20
-- Title: Hot Cocoa Break Logs
-- Difficulty: medium
--
-- Question:
-- Jack Frost wants to review all the cocoa breaks he actually took — including the cocoa type and the location he drank it in. How would you combine the necessary tables to show each logged break with its matching cocoa details and location?
--
-- Jack Frost wants to review all the cocoa breaks he actually took — including the cocoa type and the location he drank it in. How would you combine the necessary tables to show each logged break with its matching cocoa details and location?
--

-- Table Schema:
-- Table: cocoa_logs
--   log_id: INT
--   break_id: INT
--   cocoa_id: INT
--
-- Table: break_schedule
--   break_id: INT
--   location_id: INT
--
-- Table: cocoa_types
--   cocoa_id: INT
--   cocoa_name: VARCHAR
--
-- Table: locations
--   location_id: INT
--   location_name: VARCHAR
--

-- My Solution:

WITH table_1 AS (
  SELECT a.break_id, a.location_id, b.location_name
  FROM break_schedule a 
  JOIN locations b ON b.location_id = a.location_id
),

table_2 AS (
  SELECT a.break_id, a.cocoa_id, b.cocoa_name
  FROM cocoa_logs a 
  JOIN cocoa_types b ON b.cocoa_id = a.cocoa_id
)

SELECT a.break_id, a.location_name, b.cocoa_name
FROM table_1 a 
JOIN table_2 b ON b.break_id = a.break_id
