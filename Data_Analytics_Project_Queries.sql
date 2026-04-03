CREATE DATABASE PROJECT;
USE PROJECT;


/*Top 10 locations based on restaurant count*/
SELECT location, COUNT(*) AS total_restaurants
FROM zomato_cleaned
GROUP BY location
ORDER BY total_restaurants DESC
LIMIT 10;


/*Top 10 locations based on total votes*/
SELECT location, SUM(Total_votes) AS total_votes
FROM zomato_cleaned
GROUP BY location
ORDER BY total_votes DESC
LIMIT 10;

/*Top 10 locations based on average cost for two*/
SELECT location, AVG(Approx_cost_for_two) AS avg_cost
FROM zomato_cleaned
GROUP BY location
ORDER BY avg_cost DESC
LIMIT 10;

/*Location-wise average ratings*/
SELECT location, AVG(Rating) AS Avg_Rating
FROM zomato_cleaned
GROUP BY location
ORDER BY avg_rating DESC;


/*SECTION 2: Service Availability Analysis*/
/*Percentage offering online delivery*/
SELECT
online_order,
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM zomato_cleaned) AS percentage
FROM zomato_cleaned
GROUP BY online_order;

/*Percentage offering table booking*/
SELECT
Booking_table,
COUNT(*) * 100.0 / (SELECT COUNT(*) FROM zomato_cleaned) AS percentage
FROM zomato_cleaned
GROUP BY Booking_table;

/*Rating difference (online order vs no online order)*/
SELECT online_order, AVG(Rating) AS avg_rating
FROM zomato_cleaned
GROUP BY online_order;

/*Rating difference (table booking vs no table booking)*/
SELECT Booking_table, AVG(Rating) AS avg_rating
FROM zomato_cleaned
GROUP BY Booking_table;

/*SECTION 3: Rating Analysis*/
/*Average rating per restaurant type*/
SELECT Restaurant_type, AVG(Rating) AS avg_rating
FROM zomato_cleaned
GROUP BY Restaurant_type
ORDER BY avg_rating DESC;


/*SECTION 4: Cost Analysis*/
/*Cheapest, highest-rated, most reliable restaurants*/
/*Cheapest restaurants*/
SELECT Restaurant_name,
MIN(Approx_cost_for_two) AS lowest_cost
FROM zomato_cleaned
GROUP BY Restaurant_name
ORDER BY lowest_cost ASC
LIMIT 10;

/*Highest rated restaurants*/
SELECT Restaurant_name,
MAX(Rating) AS highest_rating,
SUM(Total_votes) AS total_votes
FROM zomato_cleaned
GROUP BY Restaurant_name
ORDER BY highest_rating DESC, total_votes DESC
LIMIT 10;

/*Most reliable (highest votes)*/
SELECT Restaurant_name, SUM(Total_votes) AS total_votes
FROM zomato_cleaned
GROUP BY Restaurant_name
ORDER BY total_votes DESC
LIMIT 10;

/*SECTION 5: Cuisine & Restaurant Chain Analysis*/
/*Most common restaurant types*/
SELECT Restaurant_type, COUNT(*) AS total
FROM zomato_cleaned
GROUP BY Restaurant_type
ORDER BY total DESC;

/*Most popular cuisines*/
SELECT cuisines, COUNT(*) AS total
FROM zomato_cleaned
GROUP BY cuisines
ORDER BY total DESC
LIMIT 10;

/*Top restaurant chains*/
SELECT Restaurant_name, COUNT(*) AS outlets
FROM zomato_cleaned
GROUP BY Restaurant_name
HAVING COUNT(*) > 1
ORDER BY outlets DESC
LIMIT 10;

/*Popular casual dining chains*/
SELECT Restaurant_name, COUNT(*) AS outlets
FROM zomato_cleaned
WHERE Restaurant_type LIKE '%Casual Dining%'
GROUP BY Restaurant_name
ORDER BY outlets DESC
LIMIT 10;

/*Popular quick bites chains*/
SELECT Restaurant_name, COUNT(*) AS outlets
FROM zomato_cleaned
WHERE Restaurant_type LIKE '%Quick Bites%'
GROUP BY Restaurant_name
ORDER BY outlets DESC
LIMIT 10;

/*Popular cafes*/
SELECT Restaurant_name, COUNT(*) AS outlets
FROM zomato_cleaned
WHERE Restaurant_type LIKE '%Cafe%'
GROUP BY Restaurant_name
ORDER BY outlets DESC
LIMIT 10;



