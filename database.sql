-- =========================
-- TẠO DATABASE
-- =========================
CREATE DATABASE IF NOT EXISTS QuanLyBanHang;
USE QuanLyBanHang;

-- =========================
-- BẢNG KHÁCH HÀNG
-- =========================
CREATE TABLE Customer (
    cID INT PRIMARY KEY AUTO_INCREMENT,
    cName VARCHAR(100) NOT NULL,
    cPhone VARCHAR(15) UNIQUE
);

-- =========================
-- BẢNG SẢN PHẨM
-- =========================
CREATE TABLE Product (
    pID INT PRIMARY KEY AUTO_INCREMENT,
    pName VARCHAR(100) NOT NULL,
    pPrice DECIMAL(10,2) NOT NULL CHECK (pPrice > 0)
);

-- =========================
-- BẢNG HÓA ĐƠN
-- =========================
CREATE TABLE Orders (
    oID INT PRIMARY KEY AUTO_INCREMENT,
    cID INT NOT NULL,
    oDate DATE NOT NULL,
    FOREIGN KEY (cID) REFERENCES Customer(cID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =========================
-- BẢNG CHI TIẾT HÓA ĐƠN
-- =========================
CREATE TABLE OrderDetail (
    oID INT,
    pID INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (oID, pID),
    FOREIGN KEY (oID) REFERENCES Orders(oID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (pID) REFERENCES Product(pID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- =========================
-- DỮ LIỆU MẪU
-- =========================

-- Khách hàng
INSERT INTO Customer (cName, cPhone) VALUES
('Nguyen Van A', '0123456789'),
('Tran Thi B', '0987654321');

-- Sản phẩm
INSERT INTO Product (pName, pPrice) VALUES
('Sua', 20000),
('Banh', 15000),
('Nuoc', 10000);

-- Hóa đơn
INSERT INTO Orders (cID, oDate) VALUES
(1, '2026-04-01'),
(2, '2026-04-02');

-- Chi tiết hóa đơn
INSERT INTO OrderDetail (oID, pID, quantity) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 3, 5);

-- =========================
-- TRUY VẤN MẪU
-- =========================

-- Xem danh sách hóa đơn + khách hàng
SELECT o.oID, c.cName, o.oDate
FROM Orders o
JOIN Customer c ON o.cID = c.cID;

-- Xem chi tiết hóa đơn
SELECT o.oID, p.pName, od.quantity, p.pPrice
FROM OrderDetail od
JOIN Orders o ON od.oID = o.oID
JOIN Product p ON od.pID = p.pID;

-- Tổng tiền mỗi hóa đơn
SELECT o.oID, SUM(od.quantity * p.pPrice) AS TotalAmount
FROM OrderDetail od
JOIN Product p ON od.pID = p.pID
JOIN Orders o ON od.oID = o.oID
GROUP BY o.oID;