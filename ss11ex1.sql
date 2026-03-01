-- Tạo mới database 

create database tsubasa_session11 ;

use tsubasa_session11 ;
-- 1. Tạo bảng accounts nếu chưa có
DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    balance DECIMAL(15, 2) -- Số dư tài khoản
);

-- 2. Thêm một tài khoản mẫu với số dư ban đầu là 5.000.000
INSERT INTO accounts (customer_name, balance) 
 VALUES
('Nguyen Van An', 5000000),
('Tran Thi Bich', 3000000),
('Le Minh Hoang', 7000000),
('Pham Thu Ha', 1000000),
('Do Quang Huy', 2500000),
('Vu Thi Lan', 9000000),
('Bui Thanh Nam', 1500000),
('Dang Ngoc Mai', 800000),
('Hoang Gia Bao', 4500000),
('Phan Thi Yen', 6000000);
;

-- Bước 1: Kiểm tra số dư TRƯỚC khi gửi tiền
-- Mong đợi: 5,000,000
SELECT * FROM accounts WHERE account_id = 1;

-- Bước 2: Bắt đầu giao dịch
START TRANSACTION;

    -- Bước 3: Cộng thêm 1.000.000 vào tài khoản
    UPDATE accounts 
    SET balance = balance + 1000000 
    WHERE account_id = 1;

-- Bước 4: Lưu thay đổi (Xác nhận giao dịch thành công)
COMMIT;

-- Bước 5: Kiểm tra số dư SAU khi gửi tiền
-- Mong đợi: 6,000,000
SELECT * FROM accounts WHERE account_id = 1;