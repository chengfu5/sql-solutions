-- SQL Advent Calendar - Day 5
-- Title: Elf Vacation Status
-- Difficulty: medium
--
-- Question:
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--
-- Some elves took time off after the holiday rush, but not everyone has returned to work. List all elves by name, showing their return date. If they have not returned from vacation, list their return date as "Still resting".
--

-- Table Schema:
-- Table: elves
--   elf_id: INT
--   elf_name: VARCHAR
--
-- Table: vacations
--   elf_id: INT
--   start_date: DATE
--   return_date: DATE
--

-- My Solution:

WITH latest_vacation AS (
    SELECT 
        e.elf_name,
        v.return_date,
        ROW_NUMBER() OVER (
            PARTITION BY e.elf_id 
            ORDER BY v.start_date DESC
        ) AS rn
    FROM elves e
    LEFT JOIN vacations v 
        ON e.elf_id = v.elf_id
)
SELECT 
    elf_name,
    COALESCE(return_date, 'Still resting') AS return_date
FROM latest_vacation
WHERE rn = 1
ORDER BY elf_name;
