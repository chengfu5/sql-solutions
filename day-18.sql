-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH ranked_scores AS (
  SELECT
    subject,
    quiz_date,
    score,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date) AS rn_first,
    ROW_NUMBER() OVER (PARTITION BY subject ORDER BY quiz_date DESC) AS rn_last
  FROM daily_quiz_scores
)

SELECT
  f.subject,
  f.score AS first_score,
  l.score AS last_score,
  l.score - f.score AS score_diff
FROM ranked_scores f
JOIN ranked_scores l
  ON f.subject = l.subject
WHERE f.rn_first = 1
  AND l.rn_last = 1;
