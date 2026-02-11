/* PROJECT: Cars24 Sales Inventory Analysis
   AUTHOR: Srihari Varma
   DESCRIPTION: A series of 40 SQL queries answering business requirements 
                for an automotive sales dataset.
*/

-- 1. Retrieve all columns from the dataset.
SELECT * FROM car_data;

-- 2. Display only the Car Name and Year of all cars.
SELECT Car_Name, Year FROM car_data;

-- 3. Show distinct Fuel Types available in the dataset.
SELECT DISTINCT(Fuel_Type) AS 'Fuel Types' FROM car_data WHERE Fuel_Type IS NOT NULL;

-- 4. Retrieve all cars that were manufactured in 2016.
SELECT * FROM car_data WHERE Year = '2016';

-- 5. List all cars with a Selling Price greater than 15 lakhs.
SELECT * FROM car_data WHERE Selling_Price > 15.00;

-- 6. Display all cars where the Fuel Type is Diesel.
SELECT * FROM car_data WHERE Fuel_Type = 'Diesel';

-- 7. Retrieve all Automatic cars.
SELECT * FROM car_data WHERE Transmission = 'Automatic';

-- 8. List all cars that have been driven less than 50,000 km.
SELECT * FROM car_data WHERE Kms_Driven < 50000 ORDER BY Kms_Driven;

-- 9. Find the total number of cars in the dataset.
SELECT COUNT(*) FROM car_data;

-- 10. Find the average Selling Price of all cars.
SELECT ROUND(AVG(Selling_Price), 2) AS 'Average Selling Price' FROM car_data;

-- 11. Find the total number of Diesel and Petrol cars separately.
SELECT SUM(Fuel_Type = 'Diesel') AS Diesel, SUM(Fuel_Type = 'Petrol') AS Petrol FROM car_data;

-- 12. Count how many cars have a Selling Price between 10 and 25 lakhs.
SELECT COUNT(*) AS 'Car_Count' FROM car_data WHERE Selling_Price BETWEEN 10 AND 25;

-- 13. Find the highest Present Price of any car.
SELECT * FROM car_data WHERE Present_Price = (SELECT MAX(Present_Price) FROM car_data);

-- 14. Find the lowest Selling Price of any car.
SELECT * FROM car_data WHERE Selling_Price = (SELECT MIN(Selling_Price) FROM car_data);

-- 15. Retrieve the Car Name and Selling Price for the top 5 most expensive cars.
SELECT Car_Name, Selling_Price FROM car_data ORDER BY Selling_Price DESC LIMIT 5;

-- 16. Display all cars that are either Diesel or Petrol, but not both.
SELECT * FROM car_data WHERE Fuel_Type = 'Diesel' OR Fuel_Type = 'Petrol';

-- 17. List all cars with a Present Price greater than 20 lakhs and less than 40 lakhs.
SELECT * FROM car_data WHERE Present_Price > 20 AND Present_Price < 40;

-- 18. Count the total number of Manual and Automatic cars separately.
SELECT SUM(Transmission = 'Automatic') AS 'Automatic', SUM(Transmission = 'Manual') AS 'Manual' FROM car_data;

-- 19. Retrieve all cars where the Year is between 2012 and 2016.
SELECT * FROM car_data WHERE Year BETWEEN 2012 AND 2016 ORDER BY Year;

-- 20. Find the total number of cars sold by Dealers and Individuals separately.
SELECT SUM(Seller_Type = 'Dealer') AS 'Dealer Sales', SUM(Seller_Type = 'Individual') AS 'Individual Sales' FROM car_data;

-- 21. Display all cars that have Manual Transmission and a Present Price of at least 10 lakhs.
SELECT * FROM car_data WHERE Transmission = 'Manual' AND Present_Price >= 10;

-- 22. Count the number of cars that have been driven more than 80,000 km.
SELECT COUNT(*) FROM car_data WHERE Kms_Driven > 80000;

-- 23. Find the average Selling Price of Diesel cars.
SELECT ROUND(AVG(Selling_Price), 2) AS 'Diesel Avg Price' FROM car_data WHERE Fuel_Type = 'Diesel';

-- 24. Find the average Kms Driven for Petrol cars.
SELECT ROUND(AVG(Kms_Driven), 2) AS 'Petrol Avg Kms' FROM car_data WHERE Fuel_Type = 'Petrol';

-- 25. Find the maximum Selling Price of a Manual car.
SELECT MAX(Selling_Price) FROM car_data WHERE Transmission = 'Manual';

-- 26. Find the total number of cars that are Automatic and have a Selling Price above 20 lakhs.
SELECT COUNT(*) FROM car_data WHERE Transmission = 'Automatic' AND Selling_Price > 20;

-- 27. Count how many cars have a higher Selling Price than Present Price.
SELECT COUNT(*) FROM car_data WHERE Selling_Price > Present_Price;

-- 28. Find the total number of cars manufactured before 2015 that have been driven less than 60,000 km.
SELECT COUNT(*) AS 'Total_Count' FROM car_data WHERE Year < 2015 AND Kms_Driven < 60000;

-- 29. Calculate the average Selling Price for each Fuel Type.
SELECT Fuel_Type, AVG(Selling_Price) FROM car_data GROUP BY Fuel_Type;

-- 30. Find the maximum Kms Driven for each Transmission Type.
SELECT Transmission, MAX(Kms_Driven) FROM car_data GROUP BY Transmission;

-- 31. Find Fuel Types with more than 5 cars.
SELECT Fuel_Type, COUNT(*) AS cnt FROM car_data GROUP BY Fuel_Type HAVING cnt > 5;

-- 32. Find Seller Types with an average price above 15 lakhs.
SELECT Seller_Type, AVG(Selling_Price) AS asp FROM car_data GROUP BY Seller_Type HAVING asp > 15;

-- 33. Count the number of cars for each Year where at least 3 cars are present.
SELECT Year, COUNT(*) AS cnt FROM car_data GROUP BY Year HAVING cnt > 3;

-- 34. Find max Present Price per Transmission Type where max price is > 25 lakhs.
SELECT Transmission, MAX(Present_Price) FROM car_data GROUP BY Transmission HAVING MAX(Present_Price) > 25;

-- 35. Find the total number of cars for each Fuel Type that have a Selling Price above 10 lakhs.
SELECT Fuel_Type, COUNT(*) FROM car_data WHERE Selling_Price > 10 GROUP BY Fuel_Type;

-- 36. Find the average Selling Price for each Fuel Type, but only include Diesel cars.
SELECT Fuel_Type, AVG(Selling_Price) FROM car_data WHERE Fuel_Type = 'Diesel' GROUP BY Fuel_Type;

-- 37. Find Automatic cars for each Fuel Type where there are at least 2 such cars.
SELECT Fuel_Type, COUNT(*) AS cnt FROM car_data WHERE Transmission = 'Automatic' GROUP BY Fuel_Type HAVING cnt >= 2;

-- 38. Count cars sold by Dealers vs. Individuals priced above 15 lakhs.
SELECT Seller_Type, COUNT(*) AS cnt FROM car_data WHERE Selling_Price > 15 GROUP BY Seller_Type;

-- 39. Find the Fuel Type with the highest average Present Price (manufactured after 2015).
SELECT Fuel_Type, AVG(Present_Price) AS Highest_Avg FROM car_data WHERE Year > 2015 GROUP BY Fuel_Type ORDER BY Highest_Avg DESC LIMIT 1;

-- 40. Find the total number of cars for each Transmission Type driven less than 50,000 km.
SELECT Transmission, COUNT(*) FROM car_data WHERE Kms_Driven < 50000 GROUP BY Transmission;