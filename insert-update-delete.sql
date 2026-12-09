USE northwind;
DESCRIBE suppliers;
-- 1. Add a new supplier.
INSERT INTO Suppliers (CompanyName, ContactName, ContactTitle, Address, City, Country, Phone)
VALUES ('Chick-fil-A', 'Taylor Brooks', 'Wholesale Manager', '5200 Buffington Rd', 'Atlanta', 'GA', '30349', 'USA', '555-7777');
SELECT LAST_INSERT_ID();
-- 2. Add a new product provided by that supplier
INSERT INTO Products (ProductName, SupplierID, CategoryID, QuantityPerUnit, UnitPrice, UnitsInStock, UnitsOnOrder, ReorderLevel, Discontinued)
VALUES ('Original Chicken Sandwich', 31, 6, '12 - 1 sandwich boxes', 5.49, 200, 0, 40, 0);
SELECT LAST_INSERT_ID();
-- 3. List all products and their suppliers.
SELECT Products.ProductID, Products.ProductName, Suppliers.CompanyName
FROM Products
JOIN Suppliers
ON Products.SupplierID = Suppliers.SupplierID
ORDER BY Products.ProductName;
-- 4. Raise the price of your new product by 15%.
5. List the products and prices of all products from that supplier.
6. Delete the new product.
7. Delete the new supplier.
8. List all products.
9. List all suppliers.