-- Exercise 4
-- List the planets and movies where Luke Skywalker was on the planet at the same time as at least one other human.

-- TA reference answer:
SELECT DISTINCT T_Luke.Planet_Name, T_Luke.Movie
FROM TimeTable T_Luke, TimeTable T, Characters C
WHERE T_Luke.Character_Name = 'Luke Skywalker'
    AND T.Character_Name = C.Name
    AND C.Race = 'Human'
    AND T.Character_Name <> 'Luke Skywalker'
    AND T.Planet_Name = T_Luke.Planet_Name
    AND T.Movie = T_Luke.Movie
    AND T.Time_of_Departure >= T_Luke.Time_of_Arrival
    AND T.Time_of_Arrival <= T_Luke.Time_of_Departure;
