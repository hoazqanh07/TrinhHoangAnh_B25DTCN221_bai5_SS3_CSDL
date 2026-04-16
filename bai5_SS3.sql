DROP DATABASE IF EXISTS marketOnline;
CREATE DATABASE IF NOT EXISTS marketOnline;
USE marketOnline;

CREATE TABLE IF NOT EXISTS CART_ITEMS (
    CartItemID INT PRIMARY KEY AUTO_INCREMENT, 
    UserID INT NOT NULL,                        
    ProductID INT NOT NULL,                     
    Quantity INT NOT NULL,                      
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP 
);

-- TẮT CHẾ ĐỘ AN TOÀN
SET SQL_SAFE_UPDATES = 0;

-- THÊM MỚI 
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity) 
VALUES (101, 502, 1);

-- CẬP NHẬT 
UPDATE CART_ITEMS 
SET Quantity = Quantity + 1 
WHERE UserID = 101 AND ProductID = 502;

-- XEM GIỎ HÀNG
SELECT * FROM CART_ITEMS WHERE UserID = 101;

-- SỬA SỐ LƯỢNG
UPDATE CART_ITEMS 
SET Quantity = 5 
WHERE UserID = 101 AND ProductID = 502 AND 5 > 0;

-- XÓA MÓN HÀNG (Khách hủy không mua nữa)
DELETE FROM CART_ITEMS 
WHERE UserID = 101 AND ProductID = 502;

-- KIỂM TRA LẠI (Bảng sẽ trống trơn)
SELECT * FROM CART_ITEMS WHERE UserID = 101;

-- 9. BẬT LẠI CHẾ ĐỘ AN TOÀN
SET SQL_SAFE_UPDATES = 1;