CREATE DATABASE tsubasa_session11;
USE tsubasa_session11;


CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_name VARCHAR(100) NOT NULL,
    balance DECIMAL(15, 2) NOT NULL
);

-- Thêm 10 tài khoản mẫu (Số dư ban đầu từ 5 triệu đến 50 triệu)
INSERT INTO accounts (account_name, balance) VALUES
('Nguyen Van A', 10000000.00),
('Tran Thi B', 15000000.00),
('Le Van C', 5000000.00),
('Pham Thi D', 20000000.00),
('Hoang Van E', 12500000.00),
('Vu Thi F', 30000000.00),
('Phan Van G', 8000000.00),
('Do Thi H', 45000000.00),
('Bui Van I', 17000000.00),
('Dang Thi K', 50000000.00);

-- Bước 1: Kiểm tra số dư TRƯỚC khi giao dịch
SELECT 'TRƯỚC TRANSACTION' AS Trang_Thai, account_id, account_name, balance 
FROM accounts 
WHERE account_id = 1;

-- Bước 2: Bắt đầu giao dịch (Transaction)
START TRANSACTION;

-- Bước 3: Tắt Safe Updates tạm thời và cộng thêm 1.000.000 VNĐ


UPDATE accounts 
SET balance = balance + 1000000.00 
WHERE account_id = 1;

select * from accounts;
-- Bước 4: Lưu thay đổi vĩnh viễn vào hệ thống
COMMIT;

-- Bước 5: Kiểm tra số dư SAU khi giao dịch thành công
SELECT 'SAU TRANSACTION' AS Trang_Thai, account_id, account_name, balance 
FROM accounts 
WHERE account_id = 1;


