# 2026_IntroComp_HW8
SQL Assignment for Introduction to Computer (計算機概論), Fall 2026

## Introduction
MySQL is a relational database management system (RDBMS) based on the Structured Query Language (SQL). MySQL has the following advantages:
- widely compatible
- databases are relational
- open source
- easy to use

In this homework you will load a small Star Wars database into MySQL and write SQL queries to answer questions about it.

## Environment Setup

### Install MySQL 8.4 (LTS)

See https://dev.mysql.com/doc/refman/8.4/en/installing.html

If you are using Linux, the following commands might work:
```
sudo apt-get update
sudo apt-get install mysql-server      # or: sudo apt-get install mariadb-server
# Check if mysql is up
sudo service mysql status
# Start it if it is not running
sudo service mysql start
```
You may need to [create an account](https://dev.mysql.com/doc/refman/8.4/en/create-user.html) or use root for MySQL (`sudo mysql`).

After installation, load the database with `create_starwar.sql` and `load_starwar.sql` in this repository.

In the terminal
```
git clone https://github.com/chocorowgar/2026_IntroComp_HW8.git
cd 2026_IntroComp_HW8
mysql -u username -p < data/create_starwar.sql
mysql --local-infile=1 -u username -p starwar < data/load_starwar.sql
mysql -u username -p starwar
```

### Playaround
After the instructions above, start MySQL and play with SQL commands:
```
mysql> USE starwar;
mysql> SHOW TABLES;
+-------------------+
| Tables_in_starwar |
+-------------------+
| Characters        |
| Planets           |
| TimeTable         |
+-------------------+
3 rows in set (0.00 sec)

mysql> SELECT * FROM Planets;
+----------------+------------+-------------+
| Name           | Type       | Affiliation |
+----------------+------------+-------------+
| Tatooine       | desert     | neutral     |
| Hoth           | ice        | rebels      |
| Dagobah        | swamp      | neutral     |
| Death Star     | artificial | empire      |
| Endor          | forest     | neutral     |
| Bespin         | gas        | neutral     |
| Star Destroyer | artificial | empire      |
| Kashyyyk       | forest     | rebels      |
| Corellia       | temperate  | rebels      |
| Alderaan       | temperate  | rebels      |
+----------------+------------+-------------+
10 rows in set (0.00 sec)

mysql> source sample/1.sql
+------------------+
| Character_Name   |
+------------------+
| Han Solo         |
| Lando Calrissian |
| Princess Leia    |
| Luke Skywalker   |
| R2-D2            |
+------------------+
5 rows in set (0.00 sec)
```
You can also check more sample queries in [sample/](sample/) (they are helpful!). For more SQL commands, here is [a useful SQL tutorial](https://www.w3schools.com/sql/).

## Database
We use the [star war](https://www.starwars.com/databank) database containing three files: ``TimeTable.csv``, ``Characters.csv`` and ``Planets.csv``
- ``TimeTable.csv`` records for each character and movie, what planet and when did the character go to.
- ``Characters.csv`` contains for each character, what is his/her homeworld and affiliation.
- ``Planets.csv`` records the information about each planet.

Each row of `TimeTable` is one **stay**: a character stays on a planet in a movie from `Time_of_Arrival` to `Time_of_Departure`. The length of a stay is `Time_of_Departure - Time_of_Arrival`.

## Requirement
In this assignment you are asked to write SQL queries that answer the questions below (**one query per question**) and run them with MySQL. The names of the output columns are shown in the parentheses `()`.

1. How many different planets did Luke Skywalker visit across all movies? (Count)
2. Find all characters that have never visited any rebels-affiliated planets. (Name)
3. What is the total time Princess Leia spent on planets across all movies? (Total_Time)
4. In movie 3, which characters had a stay that was longer than every stay of Luke Skywalker in movie 3? (Character_Name)
5. Find the characters, other than Luke Skywalker, who visited every planet that Luke Skywalker visited in movie 2 (also in movie 2). (Name)
6. Which characters have visited both Tatooine and Endor? (Character_Name)
7. How many stays in TimeTable are on a planet with the same affiliation as the visiting character? (Times)
8. On which planet did Darth Vader have his longest stay among the planets whose affiliation is different from his? List all of them if there is a tie. (Planet_Name)
9. What is the average length of a stay on Dagobah? (Avg_Time)
10. Who visited Endor in movie 3 and left Endor later than Luke Skywalker left Endor in movie 3? (Character_Name)

Write your answers in the files in [queries/](queries/) (`1.sql` ~ `10.sql`). You can test each one in MySQL with `source queries/1.sql`.

## Submission
Hand in a **.zip** file on ***NTU COOL*** before **2026/12/21 (Mon.) 23:59** in the following format (**student ID in lowercase**):
```
└── <your_student_ID>.zip
    └── <your_student_ID>/
        ├── 1.sql           -> SQL statement for problem 1
        ├── 2.sql           -> SQL statement for problem 2
        ├── ..
        └── 10.sql          -> SQL statement for problem 10
```
**Any invalid format of submission will result in 0 points (e.g. .rar/.7z, uppercase student ID, wrong folder structure).**

## Grading
- 10 points for each question (100 points in total).

## Note
- **The query results must not contain duplicate rows.**
- The order of rows does not matter.
- **The column names must match the names in the parentheses** (use `AS` to rename a column if needed).
- **Creating tables, temporary tables or views is not allowed.** Each file must contain exactly one SQL statement (a query combined with UNION / INTERSECT / EXCEPT counts as one statement).
- Welcome for questioning via email: chocorowgar@cmlab.csie.ntu.edu.tw, binghuatsai@cmlab.csie.ntu.edu.tw

## Disclaimer
The database and questions are based on the previous TAs' work.
