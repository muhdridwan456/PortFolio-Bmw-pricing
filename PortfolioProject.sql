SELECT *
FROM dbo.bmw_pricing
ORDER BY 1,2

-- The best-sell model BMW 

SELECT model_key,
       COUNT(*) AS Total,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM dbo.bmw_pricing
GROUP BY model_key
ORDER BY Total DESC

--How many total car type has sold

SELECT car_type,
       COUNT(*) AS Total,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM dbo.bmw_pricing
GROUP BY car_type
ORDER BY Total DESC

--Identify which colors are "market standards" and which are "niche."

SELECT paint_color,
       COUNT(*) AS Total,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM dbo.bmw_pricing
GROUP BY paint_color
ORDER BY Total DESC


--Group them into ranges (every 50 kW/hp) to see the price trend clearly.

SELECT 
    FLOOR(engine_power / 50) * 50 AS engine_power,
    COUNT(*) AS Total_car,
    ROUND(AVG(price), 2) AS Avg_price
FROM dbo.bmw_pricing
WHERE engine_power > 0
GROUP BY engine_power
ORDER BY engine_power ASC;


-- Average price of the BMW cars sold 

SELECT 
    model_key, 
    AVG(price) as avg_price, 
    COUNT(*) as total_sales
FROM bmw_pricing
GROUP BY model_key
ORDER BY avg_price DESC;

--Looking for a car with engine power above 250.

SELECT model_key, engine_power, price 
FROM bmw_pricing
WHERE engine_power > 250;


--To find the average price for each body type

SELECT 
    car_type, 
    COUNT(*) AS total_units,
    ROUND(AVG(price), 2) AS average_price
FROM bmw_pricing
WHERE price > 0 
GROUP BY car_type
ORDER BY average_price DESC;

--To find only the cars that took more than 1000 days to sell

SELECT 
    model_key, 
    registration_date, 
    sold_at,
    DATEDIFF(day, registration_date, sold_at) AS days_to_sell
FROM bmw_pricing
WHERE DATEDIFF(day, registration_date, sold_at) > 1000
ORDER BY days_to_sell DESC;

--To find out if there are specific months where BMW sales "spike" (increase sharply), you are looking for Seasonality

SELECT 
    sold_at AS sale_month,
    COUNT(*) AS total_units_sold,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage_of_total_sales
FROM bmw_pricing
WHERE sold_at IS NOT NULL
GROUP BY sold_at
ORDER BY total_units_sold DESC;

