-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyNhanSu;
USE QuanLyNhanSu;
-- 2. Tạo bảng PHONGBAN
CREATE TABLE PhongBan (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ten_phong_ban VARCHAR(100)
);
-- 3. Tạo bảng NHANVIEN
CREATE TABLE NhanVien (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    ngay_vao_lam DATE,
    phong_ban_id INT
);
-- 4. Thêm ràng buộc khoá ngoại
ALTER TABLE NhanVien
ADD CONSTRAINT fk_phongban
FOREIGN KEY (phong_ban_id) REFERENCES PhongBan(id);
-- 5. Chèn dữ liệu ban đầu
-- Thêm 3 phòng ban
INSERT INTO PhongBan (ten_phong_ban)
VALUES 
('Nhân sự'),
('Kế toán'),
('IT');
-- Thêm 2 nhân viên (mỗi người thuộc một phòng ban khác nhau)
INSERT INTO NhanVien (ho_ten, email, ngay_vao_lam, phong_ban_id)
VALUES
('Nguyễn Văn Hùng', 'hung.nv@email.com', '2022-06-15', 1),
('Trần Thị Lan', 'lan.tt@email.com', '2023-03-01', 3);
-- 6. NẠP DỮ LIỆU HÀNG LOẠT
-- 7. TRUY VẤN DỮ LIỆU
-- Hiển thị tất cả nhân viên thuộc phòng 'IT'
SELECT NhanVien.ho_ten, NhanVien.email, PhongBan.ten_phong_ban
FROM NhanVien
JOIN PhongBan ON NhanVien.phong_ban_id = PhongBan.id
WHERE PhongBan.ten_phong_ban = 'IT';
-- 8. Cập nhật dữ liệu
-- Chuyển "Trần Văn An" sang phòng 'Nhân sự'
UPDATE NhanVien
SET phong_ban_id = (
    SELECT id FROM PhongBan WHERE ten_phong_ban = 'Nhân sự'
)
WHERE ho_ten = 'Trần Văn An';
-- 9. Xoá dữ liệun
-- Xóa nhân viên "Lê Thị Bích"
DELETE FROM NhanVien
WHERE ho_ten = 'Lê Thị Bích';
