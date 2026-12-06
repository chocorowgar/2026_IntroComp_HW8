-- Exercise 5
-- Find the characters who appeared in movie 1 but not in movie 2.

-- TA reference answer:
SELECT T.Character_Name FROM TimeTable T
    WHERE T.Movie = 1
EXCEPT
SELECT T.Character_Name FROM TimeTable T
    WHERE T.Movie = 2;
