-- Exercise 3
-- How many stays did Yoda have across all movies?

-- TA reference answer:
SELECT COUNT(*) AS Num_Stays FROM TimeTable T
    WHERE T.Character_Name = 'Yoda';
