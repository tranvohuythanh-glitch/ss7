create table Phim(
		PhimId int primary key,
        TieuDe varchar(255),
        DaoDien varchar(255),
        NamPhatHanh int,
        TheLoai varchar(100),
        DiemDanhGia DECIMAL(3,1)
);
INSERT INTO Phim(PhimID,TieuDe,DaoDien,NamPhatHanh,TheLoai,DiemDanhGia)
values (1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);
-- Tìm tất cả các bộ phim của đạo diễn 'Christopher Nolan'.
select *
from Phim
where DaoDien ='Christopher Nolan' ;
-- Liệt kê các bộ phim được phát hành trong thập kỷ 2010 (từ năm 2010 đến 2019). (Sử dụng BETWEEN)
select *
from Phim
where NamPhatHanh between 2010 and 2019 ;
-- Tính điểm đánh giá trung bình của tất cả các bộ phim trong danh sách. Đặt tên cột là diem_trung_binh. (Sử dụng AVG và AS)
SELECT AVG(DiemDanhGia) AS DiemTrungBinh
FROM phim;
-- Liệt kê 3 bộ phim có điểm đánh giá cao nhất, sắp xếp theo thứ tự điểm từ cao đến thấp.
select *
from Phim
Order by DiemDanhGia DESC limit  3;
