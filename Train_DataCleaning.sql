-- check for null values
USE Superstore
Select*
FROM train
WHERE  Order_ID IS NULL
OR Order_Date IS NULL
OR Ship_Date IS NULL
OR Ship_Mode IS NULL
OR Customer_ID IS NULL
OR Customer_Name IS NULL
OR Segment IS NULL 
OR Country IS NULL 
OR City IS NULL
OR State IS NULL
OR Postal_Code IS NULL
OR Region IS NULL
OR Product_ID IS NULL
OR Category IS NULL
OR Sub_Category IS NULL
OR Product_Name IS NULL
OR Sales IS NULL