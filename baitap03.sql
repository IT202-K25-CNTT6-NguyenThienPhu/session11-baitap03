DROP PROCEDURE IF EXISTS CalculateDischargeCost;

DELIMITER //
CREATE PROCEDURE CalculateDischargeCost(
    IN p_patient_type VARCHAR(20),
    INOUT p_cost DECIMAL(18,2),
    OUT p_msg VARCHAR(255)
)
BEGIN
    IF p_cost < 0 THEN
        SET p_cost = 0;
        SET p_msg = 'Lỗi: Chi phí không hợp lệ';
    ELSE
        CASE p_patient_type
            WHEN 'BHYT' THEN SET p_cost = p_cost * 0.2;
            WHEN 'VIP' THEN SET p_cost = p_cost * 0.9;
            WHEN 'THUONG' THEN SET p_cost = p_cost * 1.0;
            ELSE SET p_cost = p_cost;
        END CASE;
        SET p_msg = 'Đã tính toán xong';
    END IF;
END //

DELIMITER ;

-- Kiểm thử
-- Trường hợp 1: BHYT (Chi phí 1,000,000 -> Đóng 200,000)
SET @cost = 1000000;
CALL CalculateDischargeCost('BHYT', @cost, @msg);
SELECT @cost AS FinalCost, @msg AS Message;

-- Trường hợp 2: VIP (Chi phí 1,000,000 -> Đóng 900,000)
SET @cost = 1000000;
CALL CalculateDischargeCost('VIP', @cost, @msg);
SELECT @cost AS FinalCost, @msg AS Message;

-- Trường hợp 3: THUONG (Chi phí 1,000,000 -> Đóng 1,000,000)
SET @cost = 1000000;
CALL CalculateDischargeCost('THUONG', @cost, @msg);
SELECT @cost AS FinalCost, @msg AS Message;

-- Trường hợp 4: Lỗi chi phí âm
SET @cost = -500000;
CALL CalculateDischargeCost('THUONG', @cost, @msg);
SELECT @cost AS FinalCost, @msg AS Message;