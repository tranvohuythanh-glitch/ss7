
create table Sach(
	MaSach int primary key,
    TieuDe varchar(255),
    TacGia varchar(255),
    TheLoai varchar(100),
    NamXuatBan int,
    TrangThai varchar(50)
);
INSERT INTO Sach(MaSach,TieuDe,TacGia,TheLoai,NamXuatBan,TrangThai)
values(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');
-- Tìm tất cả các cuốn sách của tác giả 'Nguyễn Nhật Ánh'.
SELECT *
FROM Sach
WHERE TacGia = 'Nguyễn Nhật Ánh';
-- Liệt kê tất cả các cuốn sách thuộc thể loại 'Văn học' hoặc 'Tiểu thuyết'. (Sử dụng IN)
SELECT *
FROM sach
WHERE TheLoai IN ('Văn học', 'Tiểu thuyết');
-- Đếm số lượng sách hiện đang ở trạng thái 'Đã mượn'.
select *
from Sach
where TrangThai = 'Đã mượn';
-- Liệt kê 2 cuốn sách cũ nhất trong thư viện (dựa vào năm xuất bản).
SELECT *
FROM sach
ORDER BY NamXuatBan ASC
LIMIT 2;
 


