create database ss07;
use ss07;
create table SanPham(
	MaSanPham int primary key,
    TenSanPham varchar(255),
    DanhMuc varchar(100),
    GiaBan int,
    SoLuongTon int
);
INSERT INTO SanPham(MaSanPham,TenSanPham,DanhMuc,GiaBan,SoLuongTon)
values (1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100);
-- Tìm các sản phẩm có giá bán nằm trong khoảng từ 20,000,000 đến 30,000,000. (Sử dụng BETWEEN)
select *
from SanPham
where GiaBan between 20000000 and 30000000;
-- Tìm tất cả các sản phẩm có tên chứa từ "Laptop". (Sử dụng LIKE)
select *
from SanPham
where TenSanPham like 'Laptop%';
-- Đếm tổng số sản phẩm thuộc danh mục 'Phụ kiện'. Đặt tên cột kết quả là so_luong_phu_kien. (Sử dụng COUNT và AS)
-- Tính số lượng sản phẩm trong bảng product
SELECT COUNT(*) AS so_luong_phu_kien
FROM SanPham
WHERE DanhMuc = 'Phụ kiện';
-- Liệt kê 3 sản phẩm có giá bán cao nhất. (Sử dụng ORDER BY và LIMIT)
select *
from SanPham
order by GiaBan limit 3;


