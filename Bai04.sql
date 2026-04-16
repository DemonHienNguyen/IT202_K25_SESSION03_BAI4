-- input: Là bảng Customer 
-- Output: là cột tên và email

-- Vì khi sử dụng SELECT * thì sẽ lấy tất cả các bản ghi của bảng
-- => Từ đó có thể lộ 1 loạt thông tin của khách hàng và gây thiệt  hại lớn cho công ty
-- => Cũng như có những người có email là null và có Status là không được hiện dẫn đến
-- Lỗi hệ thống và không thể gửi thư cho người đó được

-- CẤU TẠO LẠI
CREATE DATABASE `Bai04`;
USE `Bai04`;

CREATE TABLE `CUSTOMERS`(
	`CustomerID` INT PRIMARY KEY AUTO_INCREMENT,
    `FullName` VARCHAR(100),
    `Email` VARCHAR(100),
    `City` VARCHAR(50),
    `LastPurchaseDate` DATE,
	`Status` VARCHAR(20),
    `Gender` VARCHAR(10),
    `DateOfBirth` DATE,
    `Points` INT,
    `Address` VARCHAR(255)
);

INSERT INTO `CUSTOMERS` (`FullName`, `Email` , `City`, `LastPurchaseDate`, `Status`)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2025-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),
(N'Phạm Thị D', 'dpm@gmail.com', N'Hà Nội', '2025-12-01', 'Locked'),
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');

-- Thực Thi
SELECT `FullName`, `Email` FROM `CUSTOMERS`
WHERE `Status` <> 'Locked' AND `Email` <> '';