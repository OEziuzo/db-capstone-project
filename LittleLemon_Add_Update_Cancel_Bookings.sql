
-- Little Lemon: Add, Update and Cancel Bookings
-- Database: littlelemondb

USE littlelemondb;

-- TASK 1: Add a new booking
DROP PROCEDURE IF EXISTS AddBooking;

DELIMITER //

CREATE PROCEDURE AddBooking(
    IN p_booking_id INT,
    IN p_customer_id INT,
    IN p_booking_date DATE,
    IN p_table_number INT
)
BEGIN
    INSERT INTO Bookings
    (
        BookingID,
        CustomerID,
        BookingDate,
        TableNo,
        NumberOfGuests,
        StaffID,
        Customers_CustomerID
    )
    VALUES
    (
        p_booking_id,
        p_customer_id,
        p_booking_date,
        p_table_number,
        2,
        1,
        p_customer_id
    );

    SELECT 'New booking added successfully.' AS Confirmation;
END //

-- TASK 2: Update an existing booking
DROP PROCEDURE IF EXISTS UpdateBooking;

CREATE PROCEDURE UpdateBooking(
    IN p_booking_id INT,
    IN p_booking_date DATE
)
BEGIN
    UPDATE Bookings
    SET BookingDate = p_booking_date
    WHERE BookingID = p_booking_id;

    SELECT 'Booking date updated successfully.' AS Confirmation;
END //

-- TASK 3: Cancel an existing booking
DROP PROCEDURE IF EXISTS CancelBooking;

CREATE PROCEDURE CancelBooking(
    IN p_booking_id INT
)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = p_booking_id;

    SELECT CONCAT(
        'Booking ',
        p_booking_id,
        ' cancelled successfully.'
    ) AS Confirmation;
END //

DELIMITER ;

-- TASK 4: Manage an existing booking
DROP PROCEDURE IF EXISTS ManageBooking;

DELIMITER //

CREATE PROCEDURE ManageBooking(
    IN p_booking_date DATE,
    IN p_table_number INT
)
BEGIN
    DECLARE booking_count INT DEFAULT 0;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO booking_count
    FROM Bookings
    WHERE DATE(BookingDate) = p_booking_date
      AND TableNo = p_table_number;

    IF booking_count > 0 THEN
        ROLLBACK;
        SELECT 'Table is already booked. Booking cancelled.'
        AS BookingStatus;
    ELSE
        INSERT INTO Bookings
        (
            BookingDate,
            TableNo,
            NumberOfGuests,
            CustomerID,
            StaffID,
            Customers_CustomerID
        )
        VALUES
        (
            p_booking_date,
            p_table_number,
            2,
            1,
            1,
            1
        );

        COMMIT;

        SELECT 'Booking successful.'
        AS BookingStatus;
    END IF;
END //

DELIMITER ;