-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH totals AS (SELECT DATE(sent_at) AS date_only, user_name, COUNT(message_id) AS messages
FROM npn_messages a
JOIN npn_users b ON b.user_id = a.sender_id
GROUP BY a.sender_id, date_only
  ),

ranks AS (SELECT date_only, user_name, messages, 
  DENSE_RANK() OVER (PARTITION BY date_only ORDER BY messages DESC) AS rank
FROM totals
  )

SELECT date_only, user_name, messages, rank
FROM ranks
WHERE rank = 1
