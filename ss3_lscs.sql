-- drop database cus;
create database cus;
use cus;


-- 1. Tạo bằng khách hàng với hàng chục cột (mô phỏnrg bằng lớn)
CREATE TABLE CUSTOMERSr (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
-- Trạng thái tài khoan (Active, Locked ... )

Status VARCHAR(20),
Gender VARCHAR(10),
DateOfBirth DATE,
Points INT,
Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu mầu với các "Bây dữ liệu"
-- Lưu ý: Trong MySQL khong can tien to N' trước các chuoi tiềng Việt
INSERT INTO CUSTOMERSr (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyên Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm nang (hơn 6tháng )
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active' ),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked' ),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );
SELECT FullName, Email, City, LastPurchaseDate
FROM CUSTOMERSr
WHERE Email IS NOT NULL
  AND Email <> ''
  AND Status = 'Active';
-- Mới mua (loạt)
-- Lối: Không có Email
-- Lôi: Tài khoản bị khó
-- Loi: Sai thanh pho