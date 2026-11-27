USE company;

-- #1) Shows the customer locations.
CREATE OR REPLACE VIEW view_customer_locations AS
SELECT CustomerName, City, Country
FROM Customers;

SELECT * FROM view_customer_locations;


#2) Total quantity ordered for each product.

USE company;

CREATE OR REPLACE VIEW view_product_sales AS
SELECT 
    P.ProductName,
    SUM(OD.Quantity) AS TotalQuantity
FROM OrderDetails OD
JOIN Products P ON OD.ProductID = P.ProductID
GROUP BY P.ProductID, P.ProductName;

SELECT * FROM view_product_sales
where TotalQuantity < 150;

#3) Countries With the Most Customers.

CREATE VIEW view_customer_country_count as 
select country, count(*) as TotalCustomers
from Customers
group by Country
order by TotalCustomers DESC;

select *from view_customer_country_count;



#4) Orders with Shipper Information.

USE company;

CREATE OR REPLACE VIEW view_order_shipper AS
SELECT 
    O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O
JOIN Customers C ON O.CustomerID = C.CustomerID
JOIN Shippers S ON O.ShipperID = S.ShipperID;

SELECT * FROM view_order_shipper;