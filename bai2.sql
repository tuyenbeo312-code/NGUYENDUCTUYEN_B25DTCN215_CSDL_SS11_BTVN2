USE RikkeiClinicDB;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //

DELIMITER ;

-- Câu lệnh tái hiện lỗi
CALL AddInventory(10, -500);
/*
	Procedure không kiểm tra p_quantity > 0,
    nên khi truyền số âm thì phép cộng stock_quantity + p_quantity 
    thực chất trở thành trừ kho, gây thất thoát vật tư.
*/

-- Xóa procedure cũ
DROP PROCEDURE IF EXISTS AddInventory;

-- tạo lại procedure
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Kiểm tra dữ liệu hợp lệ
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'So luong nhap kho phai > 0';
    ELSE
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;

    

    