USE littlelemondb;

-- ==========================================
-- TASK 1: Create GetMaxQuantity procedure
-- ==========================================

DROP PROCEDURE IF EXISTS GetMaxQuantity;

DELIMITER //

CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(TotalQuantity) AS 'Max Quantity'
    FROM (
        SELECT
            OrderID,
            SUM(Quantity) AS TotalQuantity
        FROM OrderItems
        GROUP BY OrderID
    ) AS OrderTotals;
END //

DELIMITER ;

-- Invoke procedure
CALL GetMaxQuantity();


-- ==========================================
-- TASK 2: Create GetOrderDetail prepared statement
-- ==========================================

PREPARE GetOrderDetail FROM
'SELECT
    o.OrderID,
    SUM(oi.Quantity) AS Quantity,
    SUM(oi.Quantity * oi.UnitPrice) AS Cost
FROM Orders o
JOIN OrderItems oi
    ON o.OrderID = oi.OrderID
WHERE o.CustomerID = ?
GROUP BY o.OrderID';

-- Set CustomerID
SET @id = 1;

-- Execute prepared statement
EXECUTE GetOrderDetail USING @id;

-- Release prepared statement
DEALLOCATE PREPARE GetOrderDetail;


-- ==========================================
-- TASK 3: Create CancelOrder procedure
-- ==========================================

DROP PROCEDURE IF EXISTS CancelOrder;

DELIMITER //

CREATE PROCEDURE CancelOrder(IN order_id INT)
BEGIN
    DELETE FROM OrderDeliveryStatus
    WHERE OrderID = order_id;

    DELETE FROM OrderItems
    WHERE OrderID = order_id;

    DELETE FROM Orders
    WHERE OrderID = order_id;

    SELECT CONCAT(
        'Order ',
        order_id,
        ' has been cancelled.'
    ) AS Confirmation;
END //

DELIMITER ;