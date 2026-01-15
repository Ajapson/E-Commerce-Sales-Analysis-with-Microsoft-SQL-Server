                                 --CREATING THE ORDER_DETAILS TABLE--
CREATE TABLE Order_details (Id INT IDENTITY (100,1) PRIMARY KEY,Customer_id VARCHAR (100) UNIQUE, Order_date DATE,
    Sku_id VARCHAR (100) UNIQUE,Price INT, Qty_ordered INT, Is_gross VARCHAR (100) DEFAULT 'PAID', Is_valid  VARCHAR (100) DEFAULT '1',
	Is_net VARCHAR (100) DEFAULT 'COMPLETE', Payment_id VARCHAR (100) UNIQUE NOT NULL)

    select * from Order_details

                                --INSERTING INTO ORDER_DETAILS TABLE--
INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer001','2021-05-25', 'Product030', '4500','2','Payee001'),('Customer002','2022-01-25', 'Product029', '2500','10','Payee002'),
('Customer003','2023-12-29', 'Product028', '150','3','Payee003'),('Customer004','2024-06-07', 'Product027', '70','1','Payee004'), 
('Customer005','2022-01-15', 'Product026', '256','1','Payee005'),('Customer006','2025-11-29', 'Product025', '100','1','Payee006');

INSERT INTO Order_details VALUES('Customer007','2020-10-29', 'Product024', '1020','4','NOT PAID','0','NOT COMPLETED','Payee007'),
('Customer008','2026-02-13', 'Product023', '234','5','NOT PAID','0','NOT COMPLETED','Payee008'),
('Customer009','2022-07-31', 'Product022', '600','50','NOT PAID','0','NOT COMPLETED','Payee009'),
('Customer010','2021-04-20', 'Product021', '200','8','NOT PAID','0','NOT COMPLETED','Payee010'),
('Customer011','2020-06-28', 'Product020', '8000','4','NOT PAID','0','NOT COMPLETED','Payee011'),
('Customer012','2022-09-11', 'Product019', '45','20','NOT PAID','0','NOT COMPLETED','Payee012'),
('Customer013','2023-12-01', 'Product018', '500','3','NOT PAID','0','NOT COMPLETED','Payee013');

INSERT INTO Order_details VALUES('Customer014','2022-09-01', 'Product017', '1120','11','NOT PAID','0','NOT COMPLETED','Payee014')
INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer015','2021-05-25', 'Product016', '7','55','Payee015')
INSERT INTO Order_details VALUES('Customer016','2024-12-14', 'Product015', '100','10','NOT PAID','0','NOT COMPLETED','Payee016')
INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer017','2023-02-09', 'Product014', '165','14','Payee017')
INSERT INTO Order_details VALUES('Customer018','2024-12-14', 'Product013', '100','10','NOT PAID','0','NOT COMPLETED','Payee018')
INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer019','2023-02-09', 'Product012', '165','14','Payee019')
INSERT INTO Order_details VALUES('Customer020','2022-11-23', 'Product011', '2000','15','NOT PAID','0','NOT COMPLETED','Payee020')

INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer021','2021-11-05', 'Product010', '135','9','Payee021'),('Customer022','2022-04-30', 'Product009', '1330','8','Payee022'),
('Customer023','2019-01-01', 'Product008', '3500','10','Payee023'),('Customer024','2022-05-17', 'Product007', '590','5','Payee024'); 

INSERT INTO Order_details (Customer_id,Order_date,Sku_id,Price,Qty_ordered,Payment_id) VALUES
('Customer025','2017-05-25', 'Product006', '190','20','Payee025'),('Customer026','2024-02-19', 'Product005', '50000','1','Payee026'),
('Customer027','2022-08-17', 'Product004', '35000','2','Payee027'),('Customer028','2024-02-06', 'Product003', '15','100','Payee028'), 
('Customer029','2022-11-24', 'Product002', '3680','8','Payee029'),('Customer030','2022-12-13', 'Product001', '15500','7','Payee030');

 
               -- ADD A NEW COLUMN CALLED BEFORE_DISCOUNT TO ORDER_DETAILS TABLE
ALTER TABLE Order_details ADD Before_Discount INT

 select * from Order_details
               -- UPDATE BEFORE_DISCOUNT BASED ON PRICE AND QTY_ORDERED
UPDATE  Order_details
SET Before_Discount =Price * Qty_ordered


          -- ADD A NEW COLUMN CALLED DISCOUNT_AMOUNT TO ORDER_DETAILS TABLE
ALTER TABLE Order_details ADD Discount_Amount INT

select * from Order_details
           -- UPDATE DISCOUNT_AMOUNT BASED BY GIVING A 5% DISCOUNT ON ALL PURCHASED PRODUCT
UPDATE  Order_details
SET Discount_Amount =Before_Discount * 0.05

    -- ADD A NEW COLUMN CALLED AFTER_DISCOUNT TO ORDER_DETAILS TABLE
ALTER TABLE Order_details ADD After_Discount INT

           -- UPDATE AFTER_DISCOUNT BASED ON THE DIFFERENCE BETWEEN BEFORE_DISCOUNT AND DISCOUNT_AMOUNT
UPDATE  Order_details
SET After_Discount =Before_Discount - Discount_Amount

	                        select * from Order_details                               Delete from Order_details                      


							--CREATING THE SKU_DETAILS TABLE--
CREATE TABLE Sku_details (
    Id VARCHAR(100) PRIMARY KEY,Sku_Name VARCHAR(100) NOT NULL, Base_Price VARCHAR(100) NOT NULL, 
	Cogs INT, Category VARCHAR(100),FOREIGN KEY (Id) REFERENCES Order_details (Sku_id));

	select * from Sku_details

-- Inserting data into the table
INSERT INTO Sku_details (Id, Sku_Name, Base_Price, Cogs, Category) 
VALUES 
('Product030', 'Refrigerator', '4500', 9000, 'Appliance'),('Product029', 'Lenovo', '2500', 25000, 'Computing'),
('Product028', 'Samsung', '150', 450, 'Computing'),('Product027', 'Huawei', '70', 70, 'Computing'),
('Product026', 'Apple', '256', 256, 'Computing'),('Product025', 'Winter_glove', '100', 100, 'Fashion'),
('Product024', 'Peanut', '1020', 4080, 'Others'),('Product023', 'Sony', '234', 1170, 'Computing'),
('Product022', 'Lenovo', '600', 30000, 'Computing'),('Product021', 'Samsung', '200', 1600, 'Computing'),
('Product020', 'Huawei', '8000', 32000, 'Computing'),('Product019', 'Apple', '45', 900, 'Computing'),
('Product018', 'Gucci_jean', '500', 1500, 'Fashion'),('Product017', 'Hair_cliper', '1120', 12320, 'Others'),
('Product016', 'Soccer_ball', '7', 385, 'Etertainment'),('Product015', 'Lenovo', '100', 1000, 'Computing'),
('Product014', 'Samsung', '165', 2310, 'Computing'),('Product013', 'Huawei', '100', 1000, 'Computing'),
('Product012', 'Apple', '165', 2310, 'Computing'),('Product011', 'PS4', '2000', 30000, 'Entertainment'),
('Product010', 'TV', '135', 1215, 'Appliance'),('Product009', 'Rain_coat', '1330', 10640, 'Fashion'),
('Product008', 'Milk', '3500', 35000, 'Others'),('Product007', 'Pizza', '590', 2950, 'Others'),
('Product006', 'Pen', '190', 3800, 'Others'),('Product005', 'Sony', '50000', 50000, 'Others'),
('Product004', 'Lenovo', '35000', 70000, 'Computing'),('Product003', 'Headset', '15', 1500, 'Entertainment'),
('Product002', 'Standing_fan', '3680', 29440, 'Appliance'),('Product001', 'Shoe', '15500', 108500, 'Fashion');

                           select * from Order_details  select * from Sku_details  select * from customer_details

                                            -- CREATE CUSTOMER_DETAILS TABLE
CREATE TABLE customer_details (
    Id VARCHAR(100) PRIMARY KEY, Registered_date DATE,
    FOREIGN KEY (Id) REFERENCES Order_details (Customer_id));

select * from customer_details

-- Generated 30 random dates for registered_date column

INSERT INTO customer_details
VALUES ('Customer001','2021-04-26'),('Customer002','2021-12-26'),('Customer003','2023-10-03'),
('Customer004','2021-05-15'), ('Customer005','2020-11-27'),('Customer006','2025-10-30'),
('Customer007','2020-10-29'),('Customer008','2026-02-01'),('Customer009','2022-03-17'),
('Customer010','2021-04-02'), ('Customer011','2020-05-19'),('Customer012','2021-12-08'),
('Customer013','2022-11-02'), ('Customer014','2021-06-22'),('Customer015','2021-05-03'),
('Customer016','2024-05-14'),('Customer017','2023-01-21'),('Customer018','2024-04-14'),
('Customer019','2023-01-06'),('Customer020','2022-09-30'),('Customer021','2021-10-20'),
('Customer022','2022-04-08'),('Customer023','2018-08-13'),('Customer024','2020-02-15'),
('Customer025','2016-03-03'), ('Customer026','2024-01-25'),('Customer027','2021-11-23'),
('Customer028','2023-07-28'),('Customer029','2022-06-10'),('Customer030','2018-04-24');

  select * from Order_details  select * from Sku_details  select * from customer_details


                -- Create Payment_details table
CREATE TABLE Payment_details (Id VARCHAR(100) PRIMARY KEY,
    Payment_method VARCHAR(100),FOREIGN KEY (Id) REFERENCES Order_details (Payment_id)
);
  select * from Payment_details 
                    -- Insert into Payment_details table
INSERT INTO Payment_details (Id, Payment_method)
VALUES ('Payee001', 'Opay'), ('Payee002', 'e-transfer'),
('Payee003', 'visa'),('Payee004', 'Jazz_wallet'),('Payee005', 'Pay_mobile'),('Payee006', 'Jarapay'),
('Payee007', 'Pay_axis'),('Payee008', 'kuda'),('Payee009', 'Paypal'),('Payee010', 'Opay'),
('Payee011', 'e-transfer'),('Payee012', 'Lemfi'),('Payee013', 'Jazz_wallet'),('Payee014', 'Customer_credit'),
('Payee015', 'visa'),('Payee016', 'Pay_axis'),('Payee017', 'Skypal'),('Payee018', 'Moniepoint'),
('Payee019', 'Accesspay'),('Payee020', 'e-transfer'),('Payee021', 'GTCO'), ('Payee022', 'Pay_mobile'), 
('Payee023', 'PayGo'),('Payee024', 'Paypal'),('Payee025', 'Easypay'),('Payee026', 'JaizBank'),
('Payee027', 'Lemfi'),('Payee028', 'CIBC'),('Payee029', 'e-transfer'), ('Payee030', 'Customer_credit');

  
  select * from Order_details  select * from Sku_details  select * from customer_details  select * from Payment_details


   
            --QTN 1 & ANSWER--
-- find the highest sales order per date?

-- this query shows the highest amount of sales order per each date--
  Select Id,Order_date, MAX(After_Discount) As Highest_Score from Order_details GROUP BY Order_date,Id
 



            --QTN 2 & ANSWER--
-- During the transactions that occurred in 2021, in which month did the totaltransaction value (after_discount) reach its highest? Use is_valid = 1 to filter transaction data--
  	
    SELECT 
    order_month,
    order_year,
    highest_transaction
FROM (
    SELECT 
        MONTH(Order_date) AS order_month,
        YEAR(Order_date) AS order_year,
        MAX(after_discount) AS highest_transaction
    FROM 
        Order_details
    WHERE 
        YEAR(Order_date) = 2021
        AND is_valid = 1
    GROUP BY
        MONTH(Order_date), YEAR(Order_date)
) AS subquery
ORDER BY 
    highest_transaction DESC;

	
	--QTN 3 & ANSWER--
-- During transactions in the year 2022, which category generated the highest transaction value? Use is_valid = 1 to filter transaction data.

    SELECT TOP 1
    Sku_details.category,
    Order_details.is_valid,
    YEAR(Order_details.Order_date) AS order_year,
    SUM(Order_details.after_discount) AS total_transaction_value
FROM Order_details
INNER JOIN Sku_details
    ON Order_details.sku_id = Sku_details.Id
WHERE 
    YEAR(Order_details.Order_date) = 2022
    AND Order_details.is_valid = 1
GROUP BY 
    Sku_details.category,
    Order_details.is_valid,
    YEAR(Order_details.Order_date)
ORDER BY 
    total_transaction_value DESC;

 

  --QTN 4 & Answer
-- Sort these 5 products based on their transaction values. 1. Samsung, 2. Apple, 3. Sony, 4. Huawei, 5. Lenovo Use is_valid = 1 to filter transaction data.

	SELECT 
    Sku_details.Sku_Name,
    SUM(Order_details.after_discount) AS Total_transaction
FROM 
    Order_details
JOIN 
    Sku_details ON Order_details.sku_id = Sku_details.Id
WHERE 
    Order_details.is_valid = 1
    AND Sku_details.Sku_Name IN ('Samsung', 'Apple', 'Sony', 'Huawei', 'Lenovo')
GROUP BY 
    Sku_details.Sku_Name
ORDER BY 
    Total_transaction DESC;



    	-- QTN 5 & Answer
--Display the top 5 most popular payment methods used during 2022 (based on total unique orders). Use is_valid = 1 to filter transaction data. Source table : order_detail, payment_detail


	SELECT TOP 5
    Payment_details.Payment_method AS Payment_Method,
    COUNT(*) AS Total_Transactions
FROM 
    Order_details
JOIN 
    Payment_details ON Order_details.Payment_id = Payment_details.Id
WHERE 
    YEAR(Order_details.Order_date) = 2022
    AND Order_details.is_valid = 1
GROUP BY 
    Payment_details.Payment_method
ORDER BY 
    Total_Transactions DESC;





	-- QTN 6 & ANSWER
-- Compare the transaction values of each category in the years 2021 and 2022. Mention which categories experienced an increase in transaction values from 2021 to 2022. Use is_valid = 1 to filter transaction data.

	WITH Transactions_2021 AS (
    SELECT 
        Sku_details.category,
        SUM(Order_details.after_discount) AS total_transaction_2021
    FROM 
        Order_details
    JOIN 
        Sku_details ON Order_details.sku_id = Sku_details.Id
    WHERE 
        YEAR(Order_details.Order_date) = 2021
        AND Order_details.is_valid = 1
    GROUP BY 
        Sku_details.category
),
Transactions_2022 AS (
    SELECT 
        Sku_details.category,
        SUM(Order_details.after_discount) AS total_transaction_2022
    FROM 
        Order_details
    JOIN 
        Sku_details ON Order_details.sku_id = Sku_details.Id
    WHERE 
        YEAR(Order_details.Order_date) = 2022
        AND Order_details.is_valid = 1
    GROUP BY 
        Sku_details.category
)
SELECT 
    'Year 2021' AS year,
    t2021.category,
    t2021.total_transaction_2021 AS transaction_2021,
    t2022.total_transaction_2022 AS transaction_2022,
    CASE
        WHEN t2022.total_transaction_2022 > t2021.total_transaction_2021 THEN 'Increase'
        WHEN t2022.total_transaction_2022 < t2021.total_transaction_2021 THEN 'Decrease'
        ELSE 'No Change'
    END AS transaction_change
FROM 
    Transactions_2021 t2021
JOIN 
    Transactions_2022 t2022 ON t2021.category = t2022.category
WHERE
    (t2022.total_transaction_2022 > t2021.total_transaction_2021 OR t2022.total_transaction_2022 < t2021.total_transaction_2021)

UNION

SELECT 
    'Year 2022' AS year,
    t2022.category,
    t2021.total_transaction_2021 AS transaction_2021,
    t2022.total_transaction_2022 AS transaction_2022,
    CASE
        WHEN t2022.total_transaction_2022 > t2021.total_transaction_2021 THEN 'Increase'
        WHEN t2022.total_transaction_2022 < t2021.total_transaction_2021 THEN 'Decrease'
        ELSE 'No Change'
    END AS transaction_change
FROM 
    Transactions_2021 t2021
RIGHT JOIN 
    Transactions_2022 t2022 ON t2021.category = t2022.category
WHERE
    (t2022.total_transaction_2022 > t2021.total_transaction_2021 OR t2022.total_transaction_2022 < t2021.total_transaction_2021);


  

select * from Order_details  select * from Sku_details   select * from customer_details   select * from Payment_details



-- Drop tables in order to remove dependencies
DROP TABLE IF EXISTS Payment_details;
DROP TABLE IF EXISTS customer_details;
DROP TABLE IF EXISTS Sku_details;
DROP TABLE IF EXISTS Order_details;

