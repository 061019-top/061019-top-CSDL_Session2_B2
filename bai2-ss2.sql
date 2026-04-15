
CREATE DATABASE cntt3_database;
USE cntt3_database; 
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    Email VARCHAR(100), 
    Age INT             
);

-- 1. Email phải thêm NOT NULL để tránh dữ liệu rỗng và không được trùng
-- 2. Age cần thêm ràng buộc CHECK > 0 để ngăn chặn tuổi không được âm 
ALTER TABLE CUSTOMERS
MODIFY COLUMN email VARCHAR(100) NOT NULL UNIQUE,
MODIFY COLUMN age INT CHECK(age > 0);