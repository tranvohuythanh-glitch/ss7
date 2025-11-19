
USE qtkd2;
-- Tạo bảng mon_an
CREATE TABLE MonAn (
    MonAnId INT PRIMARY KEY,
    TenMon VARCHAR(255),
    DanhMuc VARCHAR(100),
    GiaTien INT,
    TrangThaiPhucVu VARCHAR(50)
);
-- Chèn dữ liệu mẫu
INSERT INTO MonAn (MonAnId, TenMon, DanhMuc, GiaTien, TrangThaiPhucVu) 
VALUES (1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');
-- Liệt kê các món ăn thuộc danh mục 'Món chính' hoặc 'Khai vị'. (Sử dụng IN)
SELECT *
FROM MonAn
WHERE DanhMuc IN ('Món chính', 'Khai vị');
-- Tìm món ăn có giá rẻ nhất trong số các món đang được phục vụ ('Đang phục vụ'). (Kết hợp MIN và WHERE)
SELECT *
FROM MonAn
WHERE GiaTien = (
    SELECT MIN(GiaTien)
    FROM MonAn
    WHERE TrangThaiPhucVu = 'Đang phục vụ'
)
AND TrangThaiPhucVu = 'Đang phục vụ';
-- Tìm tất cả các món ăn có chữ 'Bò' trong tên món. (Sử dụng LIKE)
select *
from MonAn
where TenMon LIKE '%Bò%';
-- Liệt kê 3 món ăn có giá tiền từ thấp đến cao nhất. (Sử dụng ORDER BY và LIMIT)
SELECT *
FROM MonAn
ORDER BY GiaTien ASC
LIMIT 3;




