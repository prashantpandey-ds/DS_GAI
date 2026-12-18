-- Exploratory data analysis in MySQL. Select your database first.
-- Inspect schema and sample records.
DESCRIBE dataset_1;
SELECT * FROM dataset_1 LIMIT 10;
-- Dataset size and unique categories.
SELECT COUNT(*) AS total_records, COUNT(DISTINCT Destination) AS unique_destinations, COUNT(DISTINCT Passanger) AS unique_passengers FROM dataset_1;
-- Missing values.
SELECT COUNT(*)-COUNT(Destination) AS missing_destination, COUNT(*)-COUNT(Weather) AS missing_weather, COUNT(*)-COUNT(Passanger) AS missing_passenger, COUNT(*)-COUNT(Temperature) AS missing_temperature FROM dataset_1;
-- Temperature summary.
SELECT MIN(Temperature) AS minimum_temperature, MAX(Temperature) AS maximum_temperature, ROUND(AVG(Temperature),2) AS average_temperature FROM dataset_1;
-- Journey frequency by destination.
SELECT Destination, COUNT(*) AS journeys FROM dataset_1 GROUP BY Destination ORDER BY journeys DESC;
-- Weather distribution and average temperature.
SELECT Weather, COUNT(*) AS journeys, ROUND(AVG(Temperature),2) AS average_temperature FROM dataset_1 GROUP BY Weather ORDER BY journeys DESC;
-- Passenger categories.
SELECT Passanger, COUNT(*) AS journeys FROM dataset_1 GROUP BY Passanger ORDER BY journeys DESC;
-- Destination and weather combinations.
SELECT Destination, Weather, COUNT(*) AS journeys FROM dataset_1 GROUP BY Destination, Weather ORDER BY journeys DESC;
-- Destinations with at least five records.
SELECT Destination, COUNT(*) AS journeys FROM dataset_1 GROUP BY Destination HAVING COUNT(*) >= 5 ORDER BY journeys DESC;
-- Share of journeys going home.
SELECT ROUND(100.0 * SUM(CASE WHEN Destination = 'Home' THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0),2) AS home_percentage FROM dataset_1;
-- Interpretation: use the actual query results to identify the most common destination,
-- weather patterns and missing data. Counts represent records, not necessarily unique people.
