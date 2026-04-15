CREATE DATABASE customer_management;
USE customer_management;

CREATE TABLE customer (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Age INT
);

-- Phân tích và giải quyết vấn đề
-- Email dữ liệu rác => bắt buộc người dùng nhập email.
-- Khách hàng nhập tuổi là -5 => check tuổi nhập vào, dưới 0, hệ thống báo lỗi, từ chối thêm vào bảng.

ALTER TABLE customer
MODIFY Email VARCHAR(100) NOT NULL UNIQUE,
MODIFY Age INT CHECK ( Age > 0 );


