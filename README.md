# Superstore-Sales-Analysis

# SQL Server 
I will normalize this dataset into related tables.

## Objective
The purpose of this project is to split the train dataset into different relevant tables depending on the data provided.
Dataset
The dataset named “train” consisted of several columns:
- Row_ID
- Order_ID
- Order_Date 
- Ship_Date
- Ship_Mode
- Customer_ID
- Customer_Name 
- Segment
- Country
- City 
- State
- Postal_Code
- Region
- Product_ID
- Category
- Sub_Category
- Product_Name
- Sales
  
## Data Cleaning
I checked for null values using the IS NULL statement
The dataset was relatively clean.

## Database design
I split the dataset into four different tables, that is, sales, orders, products, and customers. 
This was done to reduce data redundancy, establish relationships between tables and provide a backbone for future analysis.
 
## Normalisation
- Customers: Includes customer attributes like customer ID, customer name and segments to which the customer belonged to. Customer ID is set as a primary key to uniquely identify customers without relying on remembering names. 
Orders: Contains order date, ship date, ship mode, and geographic information. Order_ID is the primary key, while Customer_ID acts as a foreign key linking each order to a customer.
- Products: This involves information like product names and categories in which they belong. Product ID was used as a unique identifier.
- Sales: Acts as a transaction-level table linking orders and products. It contains the Order_ID and Product_ID foreign keys along with Sales_Amount, allowing sales values to be associated with individual order-product combinations.

## Relationships & Constraints
Primary Keys: Order ID in Orders table, Customer ID in Customers table, Product ID in Products table.
Foreign Keys: Customer ID in Orders table, Order and Product ID in Sales table.
Product and sales table are related due to product ID, Orders and sales table are related due to order ID, Customers and orders table are related due to Customer ID.

## Techniques used
- INSERT INTO
- UPDATE
- ALTER TABLE
- SELECT
- DISTINCT
- JOIN
- IS NULL
- SET
- DROP COLUMN
- OR 

## Database concepts
- Primary keys
- Foreign keys
- Normalisation
- Data Validation

## Outcome
- The original “train” dataset was transformed into four tables: Customers, Orders, Products and Sales.
- Primary and Foreign keys were established to maintain relationships between entities.
- The main outcome of this project was to create a structured and normalised database to provide a foundation for future analysis.

# Excel – Descriptive analysis 
I exported the tables from SQL to excel using SQL server’s export wizard

## Objective
Three business questions were established:
- Which geographic location contributed to the highest sales?
- Which customer generated the most sales and to which segment do they belong?
- Which sub-categories had the highest total sales?

## Data analysis
- It was necessary to merge relevant tables before carrying out analysis due to information being distributed across four tables.
- I used Power Query to combine the relevant tables. The existing primary and foreign key structure made it possible to identify the appropriate matching columns for each merge.
- I merged the Orders and Sales tables using Order_ID as a matching key. I then retained relevant geographic and sales columns required for the analysis.
- To merge sales and customers I first merged customers and orders table, because there was no established relationship between Customers and sales. I then merged the resulting table with Sales  using Order_ID  as a matching key between Orders and Sales. I retained Customer_Name, Segment, Customer_ID for analysis.
- Lastly, I merged the products and sales table as there was already an existing relationship between the two tables. Keeping information like: Product_Name, Product_ID,Category, and Sub_Category.
From there I was able to create pivot tables for descriptive analysis.

- Techniques used
- Power Query
- Pivot tables
- UNIQUE
- COUNTIF
- Conditional Formatting

## Key Insights

- Geographic
California, which is in the west region, was the state with the highest total sales, exceeding New York which followed closely behind by 139,945.42. The south region had the most total sales while the west region was in the bottom two of total sales. This could indicate that sales performance varies considerably by state and region.
- Customers
Out of the top 10 customers with the most sales generated, 70% of them were recorded as consumers. However, Home Office segment had the highest average sales. The customer with the highest total sales generated under the name of Sean Miller belonged to the Home Office segment and was 5,990.85 higher than second place. This shows that frequency and average value tell different stories.
- Products
The Canon imageCLASS 2200 Advanced Copier generated the most sales and is recorded under the “Copiers” Sub-Category and “Technology” Category. It surpassed the product with the second most total sales by 34,146.45. Copiers, however, only generated a total of 146,248.07 in sales, ranking them 8th amongst 17 subcategories. Technology had the highest average sales, exceeding the second highest category by 105.71. This implies that individual product performance does not necessarily reflect the performance of the entire sub-category.

Note: all values are in US dollars




# Diagnostic Analysis of Sales 

## Objective
The purpose of this project was to investigate the factors contributing to the right-skewed distribution of sales through exploratory and diagnostic analysis.
Histogram of Sales distribution.
 
## Observations
The histogram revealed a heavily right-skewed sales distribution, suggesting that a relatively small number of high-value transactions were influencing the overall distribution.
Three business questions developed as a result:
-	How exactly do customers contribute to the right tail? 
-	What products contributed to the right tail of the distribution?
-	Which locations contributed most to the right-skewed sales distribution?
Features Used 
- Pandas
- Matplotlib
- NumPy
- Merge
- Aggregations
- Group by
- Key Findings


## Key Insights
- Customer behaviour
When analysing customer behaviour, a new metric named “Order ratio” which is the ratio between a particular customer’s maximum order and total purchases (Order ratio = customer's maximum order ÷ customer's total sales). A ratio close to 1 indicates that a large proportion of the customer's total sales came from a single transaction. Five Customers were identified: Bill Shonely (0.87), Grant Thornton (0.86), Raymond Buch (0.93), Sean Miller (0.90), Tamara Chand (0.92). Of the five customers, Raymond Buch had the highest number of orders (18) but his maximum order made up 93% of his total purchases. Sean Miller and Tamara Chand had the two most expensive orders with 22638.48 and 17499.95 respectively which shows a significant contribution to the right tail of the distribution with both having a ratio above 90%. Grant Thornton had relatively few orders, but two were above the 95th percentile, indicating that a high proportion of their purchasing activity consisted of high-value transactions.

- Product distribution
The Canon imageCLASS 2200 Advanced Copier stood out as the product with the highest total sales, generating 61599.83 but was purchased five times, well within the top 20 most purchased products. Calculating the mean and median for count of purchases, the value was approximately 2.2. I therefore examined products with particularly low purchase frequencies.  Ativa V4110MDD Micro-Cut Shredder (7699.89), 3D Systems Cube Printer, 2nd Generation, Magenta (14299.89), Okidata MB760 Printer (7834.40), Zebra GX420t Direct Thermal/Thermal Transfer Printer (5521.88), Zebra ZM400 Thermal Label Printer (6965.70) were purchased twice. Cisco TelePresence System EX90 Videoconferencing Unit (22638.48), Cubify CubeX 3D Printer Triple Head Print (7999.98) were purchased once. These products demonstrate that a small number of high-ticket items contributed disproportionately to the right tail of the sales distribution.

- Location 
This section was to investigate where exactly these high value sales are concentrated. New York City generated 133,948.15 in sales above the 95th percentile, almost double the contribution of Los Angeles (68,889.19), indicating that high-value sales are geographically concentrated in a small number of major cities.

- Conclusion
The diagnostic analysis identified several factors contributing to the right tail of the sales distribution. For customers, Sean Miller and Tamara Chand made a significant contribution, because their largest purchases accounted for approximately 90% of their total spending. For products, The Cisco TelePresence System EX90 demonstrated how a single high-value transaction can contribute to the extreme right tail of the sales distribution. Geographically, high-value sales were concentrated in a small number of major cities, with New York City contributing the greatest sales amount above the 95th percentile. 
Note: All monetary values are in USD.










