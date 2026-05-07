CREATE DATABASE RikkeiClinicDB_database;
USE RikkeiClinicDB_database;

CREATE TABLE Appointments (
    Appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    Patient_Name VARCHAR(100),
    Appointment_Date DATETIME,
    Status VARCHAR(20) 
);

INSERT INTO Appointments (Patient_Name, Appointment_Date, Status) VALUES
('Nguyen Van A', '2026-05-06 08:00:00', 'Pending'),
('Tran Thi B', '2026-05-06 09:00:00', 'Completed'),
('Le Van C', '2026-05-06 10:00:00', 'Pending'),
('Pham Thi D', '2026-05-06 11:00:00', 'Completed');

DELIMITER //
CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
	UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id;
END //
DELIMITER ;

DROP PROCEDURE CancelAppointment;

DELIMITER //
CREATE PROCEDURE CancelAppointment(
    IN p_appointment_id INT
)
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
    AND status = 'Pending';
END //
DELIMITER ;





