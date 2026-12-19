-- SQL Filtering and Operators | MySQL / DBeaver
CREATE TABLE IF NOT EXISTS travel_practice (id INT PRIMARY KEY, destination VARCHAR(30), passenger VARCHAR(30), weather VARCHAR(20), temperature INT);
DELETE FROM travel_practice;
INSERT INTO travel_practice VALUES (1,'Home','Alone','Sunny',30),(2,'Work','Friend','Rainy',24),(3,'Home','Family','Cloudy',28),(4,'Market','Alone','Sunny',32),(5,'Work','Alone','Sunny',30),(6,'Home','Friend','Rainy',22);
-- Display all records
SELECT * FROM travel_practice;
-- Unique destinations
SELECT DISTINCT destination FROM travel_practice;
-- Filter by destination
SELECT * FROM travel_practice WHERE destination='Home';
-- AND, OR, NOT
SELECT * FROM travel_practice WHERE destination='Home' AND temperature=30;
SELECT * FROM travel_practice WHERE destination='Home' OR weather='Sunny';
SELECT * FROM travel_practice WHERE NOT destination='Home';
-- IN, BETWEEN, LIKE
SELECT * FROM travel_practice WHERE destination IN ('Home','Work');
SELECT * FROM travel_practice WHERE temperature BETWEEN 24 AND 30;
SELECT * FROM travel_practice WHERE passenger LIKE 'F%';
-- Comparison and sorting
SELECT * FROM travel_practice WHERE temperature>=30 ORDER BY temperature DESC;
SELECT * FROM travel_practice ORDER BY temperature DESC, id LIMIT 3;
