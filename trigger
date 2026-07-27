DELIMITER //

CREATE TRIGGER bill_status
BEFORE INSERT ON Billing
FOR EACH ROW
BEGIN
IF NEW.amount>0 THEN
SET NEW.payment_status='Paid';
END IF;
END //
DELIMITER ;
