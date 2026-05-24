CREATE DATABASE tsubasa_session11;
USE tsubasa_session11;


CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL
);

DELIMITER //

CREATE PROCEDURE withdraw_money(
    IN p_account_id INT, 
    IN p_amount DECIMAL(15,2)
)
BEGIN
    -- Khai báo biến để lưu số dư sau khi trừ
    DECLARE v_new_balance DECIMAL(15,2);

    -- 1. Bắt đầu giao dịch
    START TRANSACTION;

    -- 2. Thực hiện trừ tiền (Cứ trừ trước đã)
    UPDATE accounts 
    SET balance = balance - p_amount 
    WHERE account_id = p_account_id;

    -- 3. Lấy số dư mới nhất gán vào biến để kiểm tra
    SELECT balance INTO v_new_balance 
    FROM accounts 
    WHERE account_id = p_account_id;

    -- 4. Logic kiểm tra điều kiện
    IF v_new_balance < 0 THEN
        -- Tình huống lỗi: Tiền bị âm -> Hủy bỏ giao dịch
        ROLLBACK;
        SELECT CONCAT('Giao dịch thất bại! Số dư không đủ. Tài khoản vẫn còn: ', 
                      (v_new_balance + p_amount)) AS message;
    ELSE
        -- Tình huống tốt: Tiền vẫn dương -> Lưu giao dịch
        COMMIT;
        SELECT CONCAT('Rút tiền thành công! Số dư mới là: ', v_new_balance) AS message;
    END IF;

END //

DELIMITER ;


-- Gọi thủ tục
CALL withdraw_money(2, 500000);

-- Kiểm tra lại database (Kết quả mong đợi: Balance vẫn là 300.000)
SELECT * FROM accounts WHERE account_id = 2;


-- Gọi thủ tục
CALL withdraw_money(2, 100000);

-- Kiểm tra lại database (Kết quả mong đợi: Balance còn 200.000)
SELECT * FROM accounts WHERE account_id = 2;


