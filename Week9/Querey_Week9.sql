use company;
DELIMITER $$
CREATE PROCEDURE SelectCustomerByCountry(IN c VARCHAR(45))
BEGIN
	SELECT * FROM Customers 
    WHERE Country = c;
END $$
    
DELIMITER ;

SET @country = "Spain";
Select @country;
CALL SelectCustomerByCountry(@country);
SELECT @country;

DELIMITER $$
CREATE PROCEDURE GetOrderCountByShipper(IN shipper varchar(45), OUT count INT)
BEGIN
	SELECT COUNT(OrderID) INTO count
    FROM Orders
	JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID
    WHERE ShipperName = shipper;
END $$
DELIMITER ;


select ShipperName from Shippers;
SET @order_cnt = 0;
SELECT @order_cnt;
Call GetOrderCountByShipper("United Package", @order_cnt);
SELECT @order_cnt;

DELIMITER $$
CREATE PROCEDURE GetCustomerSalesOut( 
	IN inCustomerID INT,
    OUT outName VARCHAR(255),
    OUT outSales FLOAT)
BEGIN
	Select CustomerName INTO outName
    FROM Customers
    WHERE CustomerID = inCustomerID;
    
    SELECT IFNULL(SUM(p.Price * od.Quantity), 0) INTO outSales
    FROM Orders o 
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Products p on p.ProductID = od.ProductID
    WHERE O.CustomerID = inCustomerID;
end $$
DELIMITER ;
    
CALL GetCustomerSalesOut(5, @name, @sales); SELECT @name, @sales;
CALL GetCustomerSalesOut(2, @name, @sales); SELECT @name, @sales;

    

