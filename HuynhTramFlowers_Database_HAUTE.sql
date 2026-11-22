-- ============================================================================
-- DỰ ÁN BÀI TẬP LỚN: WEBSITE BÁN HOA TƯƠI HAUTE FLOWERS (CAO LÃNH, ĐỒNG THÁP)
-- HỆ THỐNG CƠ SỞ DỮ LIỆU SQL SERVER CHUẨN 3NF
-- TÁC GIẢ: PHẠM HUỲNH TRÂM
-- CÔNG NGHỆ: C# .NET FRAMEWORK 4.8 / ADO.NET / SQL SERVER
-- ============================================================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'HuynhTramFlowersDB')
BEGIN
    ALTER DATABASE HuynhTramFlowersDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HuynhTramFlowersDB;
END
GO

CREATE DATABASE HuynhTramFlowersDB
COLLATE Vietnamese_CI_AS;
GO

USE HuynhTramFlowersDB;
GO

-- 1. BẢNG VAI TRÒ (Roles)
CREATE TABLE VaiTro (
    MaVaiTro INT IDENTITY(1,1) PRIMARY KEY,
    TenVaiTro NVARCHAR(50) NOT NULL UNIQUE,
    MoTa NVARCHAR(255) NULL
);
GO

-- 2. BẢNG NGƯỜI DÙNG (Users)
CREATE TABLE NguoiDung (
    MaNguoiDung INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(20) NOT NULL UNIQUE,
    MatKhauHash NVARCHAR(255) NOT NULL,
    Salt NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NULL,
    GoogleId NVARCHAR(100) NULL,
    AnhDaiDien NVARCHAR(255) DEFAULT '/Content/images/user-default.png',
    DiaChi NVARCHAR(255) NULL,
    DiemTichLuy INT DEFAULT 0,
    MaVaiTro INT NOT NULL,
    TrangThai NVARCHAR(20) DEFAULT N'HoatDong' CHECK (TrangThai IN (N'HoatDong', N'BiKhoa')),
    NgayTao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_NguoiDung_VaiTro FOREIGN KEY (MaVaiTro) REFERENCES VaiTro(MaVaiTro)
);
GO

-- 3. BẢNG DANH MỤC (Categories)
CREATE TABLE DanhMuc (
    MaDanhMuc INT IDENTITY(1,1) PRIMARY KEY,
    TenDanhMuc NVARCHAR(100) NOT NULL,
    Slug VARCHAR(100) NOT NULL UNIQUE,
    MoTa NVARCHAR(500) NULL,
    HinhAnh NVARCHAR(255) NULL,
    ThuTu INT DEFAULT 1,
    TrangThai BIT DEFAULT 1
);
GO

-- 4. BẢNG LOÀI HOA (Flower Types / Single Flowers)
CREATE TABLE LoaiHoa (
    MaLoaiHoa INT IDENTITY(1,1) PRIMARY KEY,
    TenLoaiHoa NVARCHAR(100) NOT NULL,
    TenKhoaHoc NVARCHAR(100) NULL,
    YNghia NVARCHAR(1000) NOT NULL,
    MauSacChinh NVARCHAR(100) NULL,
    HuongDanBaoQuanRieng NVARCHAR(1000) NULL,
    HinhAnh NVARCHAR(255) NULL
);
GO

-- 5. BẢNG BÓ HOA (Bouquets)
CREATE TABLE BoHoa (
    MaBoHoa INT IDENTITY(1,1) PRIMARY KEY,
    MaDanhMuc INT NOT NULL,
    TenBoHoa NVARCHAR(150) NOT NULL,
    Slug VARCHAR(150) NOT NULL UNIQUE,
    MoTaNgan NVARCHAR(500) NOT NULL,
    MoTaChiTiet NVARCHAR(MAX) NOT NULL,
    YNghiaTongThe NVARCHAR(MAX) NOT NULL,
    GiaGoc DECIMAL(18,0) NOT NULL CHECK (GiaGoc >= 0),
    GiaKhuyenMai DECIMAL(18,0) NULL CHECK (GiaKhuyenMai >= 0),
    HinhAnhChinh NVARCHAR(255) NOT NULL,
    Nhan NVARCHAR(50) NULL, -- 'Bestseller', 'Next Day Available', 'Flash Sale', 'Mới'
    KichThuoc NVARCHAR(100) DEFAULT N'Tiêu chuẩn (Cao 50cm, Rộng 40cm)',
    DipPhuHop NVARCHAR(255) NULL,
    HuongDanBaoQuan NVARCHAR(MAX) NULL,
    SoLuongTon INT DEFAULT 50 CHECK (SoLuongTon >= 0),
    SoLuotXem INT DEFAULT 0,
    SoLuotBan INT DEFAULT 0,
    DaXoa BIT DEFAULT 0,
    NgayTao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_BoHoa_DanhMuc FOREIGN KEY (MaDanhMuc) REFERENCES DanhMuc(MaDanhMuc)
);
GO

-- 6. BẢNG HÌNH ẢNH BÓ HOA (Gallery Images)
CREATE TABLE HinhAnhBoHoa (
    MaHinhAnh INT IDENTITY(1,1) PRIMARY KEY,
    MaBoHoa INT NOT NULL,
    DuongDanAnh NVARCHAR(255) NOT NULL,
    LaAnhChinh BIT DEFAULT 0,
    ThuTu INT DEFAULT 1,
    CONSTRAINT FK_HinhAnh_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa) ON DELETE CASCADE
);
GO

-- 7. BẢNG QUAN HỆ BÓ HOA - LOÀI HOA (N-N Bouquet - Flower Types)
CREATE TABLE BoHoa_LoaiHoa (
    MaBoHoa INT NOT NULL,
    MaLoaiHoa INT NOT NULL,
    SoLuongCanh INT DEFAULT 1 CHECK (SoLuongCanh > 0),
    VaiTroHoa NVARCHAR(100) DEFAULT N'Hoa chính', -- 'Hoa chính', 'Hoa phụ', 'Điểm xuyết'
    PRIMARY KEY (MaBoHoa, MaLoaiHoa),
    CONSTRAINT FK_BHLH_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa) ON DELETE CASCADE,
    CONSTRAINT FK_BHLH_LoaiHoa FOREIGN KEY (MaLoaiHoa) REFERENCES LoaiHoa(MaLoaiHoa)
);
GO

-- 8. BẢNG GIỎ HÀNG (Shopping Cart)
CREATE TABLE GioHang (
    MaGioHang INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL UNIQUE,
    NgayTao DATETIME DEFAULT GETDATE(),
    NgayCapNhat DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_GioHang_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 9. BẢNG CHI TIẾT GIỎ HÀNG (Cart Items)
CREATE TABLE ChiTietGioHang (
    MaChiTiet INT IDENTITY(1,1) PRIMARY KEY,
    MaGioHang INT NOT NULL,
    MaBoHoa INT NOT NULL,
    SoLuong INT NOT NULL DEFAULT 1 CHECK (SoLuong > 0),
    LoiNhanThiep NVARCHAR(500) NULL,
    NgayThem DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_CTGH_GioHang FOREIGN KEY (MaGioHang) REFERENCES GioHang(MaGioHang) ON DELETE CASCADE,
    CONSTRAINT FK_CTGH_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa)
);
GO

-- 10. BẢNG ĐỊA CHỈ GIAO HÀNG (Address Book)
CREATE TABLE DiaChiGiaoHang (
    MaDiaChi INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL,
    TenNguoiNhan NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(20) NOT NULL,
    DiaChiCuThe NVARCHAR(255) NOT NULL,
    PhuongXa NVARCHAR(100) NULL,
    QuanHuyen NVARCHAR(100) NULL,
    TinhThanh NVARCHAR(100) DEFAULT N'Đồng Tháp',
    LaMacDinh BIT DEFAULT 0,
    CONSTRAINT FK_DiaChi_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 11. BẢNG MÃ GIẢM GIÁ (Discount Vouchers)
CREATE TABLE MaGiamGia (
    MaGiamGia INT IDENTITY(1,1) PRIMARY KEY,
    Code VARCHAR(30) NOT NULL UNIQUE,
    MoTa NVARCHAR(255) NOT NULL,
    PhanTramGiam INT DEFAULT 0 CHECK (PhanTramGiam >= 0 AND PhanTramGiam <= 100),
    SoTienGiamToiDa DECIMAL(18,0) DEFAULT 0,
    DonHangToiThieu DECIMAL(18,0) DEFAULT 0,
    SoLuong INT DEFAULT 100,
    DaDung INT DEFAULT 0,
    NgayBatDau DATETIME NOT NULL,
    NgayKetThuc DATETIME NOT NULL,
    TrangThai BIT DEFAULT 1
);
GO

-- 12. BẢNG ĐƠN HÀNG (Orders)
CREATE TABLE DonHang (
    MaDonHang INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHangCode VARCHAR(30) NOT NULL UNIQUE,
    MaNguoiDung INT NOT NULL,
    MaGiamGia INT NULL,
    HoTenNguoiNhan NVARCHAR(100) NOT NULL,
    SoDienThoaiNguoiNhan VARCHAR(20) NOT NULL,
    DiaChiGiaoHang NVARCHAR(500) NOT NULL,
    NgayGiaoHang DATE NOT NULL,
    GioGiaoHang NVARCHAR(50) NOT NULL,
    LoiNhanThiep NVARCHAR(MAX) NULL,
    PhuongThucThanhToan NVARCHAR(50) NOT NULL DEFAULT N'COD', -- 'COD', 'ChuyenKhoanQR'
    TrangThaiThanhToan NVARCHAR(50) NOT NULL DEFAULT N'ChuaThanhToan', -- 'ChuaThanhToan', 'DaThanhToan'
    PhiGiaoHang DECIMAL(18,0) DEFAULT 0,
    TongTienHang DECIMAL(18,0) NOT NULL,
    SoTienGiam DECIMAL(18,0) DEFAULT 0,
    TongThanhToan DECIMAL(18,0) NOT NULL,
    TrangThaiDonHang NVARCHAR(50) NOT NULL DEFAULT N'CHO_XAC_NHAN' 
        CHECK (TrangThaiDonHang IN (N'CHO_XAC_NHAN', N'DANG_CAM_HOA', N'DANG_GIAO', N'HOAN_TAT', N'DA_HUY')),
    GhiChu NVARCHAR(500) NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_DonHang_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT FK_DonHang_MaGiamGia FOREIGN KEY (MaGiamGia) REFERENCES MaGiamGia(MaGiamGia)
);
GO

-- 13. BẢNG CHI TIẾT ĐƠN HÀNG (Order Details)
CREATE TABLE ChiTietDonHang (
    MaChiTiet INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHang INT NOT NULL,
    MaBoHoa INT NOT NULL,
    TenBoHoa NVARCHAR(150) NOT NULL,
    DonGia DECIMAL(18,0) NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    ThanhTien DECIMAL(18,0) NOT NULL,
    LoiNhanThiep NVARCHAR(500) NULL,
    CONSTRAINT FK_CTDH_DonHang FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang) ON DELETE CASCADE,
    CONSTRAINT FK_CTDH_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa)
);
GO

-- 14. BẢNG HOA YÊU THÍCH (Wishlist)
CREATE TABLE YeuThich (
    MaYeuThich INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL,
    MaBoHoa INT NOT NULL,
    NgayYeuThich DATETIME DEFAULT GETDATE(),
    CONSTRAINT UQ_YeuThich UNIQUE (MaNguoiDung, MaBoHoa),
    CONSTRAINT FK_YeuThich_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE,
    CONSTRAINT FK_YeuThich_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa) ON DELETE CASCADE
);
GO

-- 15. BẢNG ĐÁNH GIÁ HOA (Reviews)
CREATE TABLE DanhGia (
    MaDanhGia INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL,
    MaBoHoa INT NOT NULL,
    MaDonHang INT NULL,
    SoSao INT NOT NULL CHECK (SoSao >= 1 AND SoSao <= 5),
    NoiDung NVARCHAR(1000) NOT NULL,
    NgayDanhGia DATETIME DEFAULT GETDATE(),
    TrangThaiDuyet BIT DEFAULT 1,
    CONSTRAINT FK_DanhGia_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT FK_DanhGia_BoHoa FOREIGN KEY (MaBoHoa) REFERENCES BoHoa(MaBoHoa),
    CONSTRAINT FK_DanhGia_DonHang FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang)
);
GO

-- 16. BẢNG BÀI VIẾT MẸO CHĂM SÓC HOA (Care Tips Articles)
CREATE TABLE BaiViet_MeoChamSoc (
    MaBaiViet INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(255) NOT NULL,
    Slug VARCHAR(255) NOT NULL UNIQUE,
    MaLoaiHoa INT NULL,
    TomTat NVARCHAR(500) NOT NULL,
    NoiDung NVARCHAR(MAX) NOT NULL,
    HinhAnh NVARCHAR(255) NOT NULL,
    LuotXem INT DEFAULT 0,
    NgayTao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_MeoChamSoc_LoaiHoa FOREIGN KEY (MaLoaiHoa) REFERENCES LoaiHoa(MaLoaiHoa)
);
GO

-- 17. BẢNG BÀI ĐĂNG GÓC TRÒ CHUYỆN (Garden Talk Posts)
CREATE TABLE BaiDang_GocTroChuyen (
    MaBaiDang INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL,
    TieuDe NVARCHAR(255) NOT NULL,
    NoiDung NVARCHAR(MAX) NOT NULL,
    HinhAnh NVARCHAR(255) NULL,
    SoLuotThich INT DEFAULT 0,
    TrangThaiDuyet BIT DEFAULT 1,
    NgayTao DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_GardenTalk_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE
);
GO

-- 18. BẢNG BÌNH LUẬN GÓC TRÒ CHUYỆN (Garden Talk Comments)
CREATE TABLE BinhLuan (
    MaBinhLuan INT IDENTITY(1,1) PRIMARY KEY,
    MaBaiDang INT NOT NULL,
    MaNguoiDung INT NOT NULL,
    NoiDung NVARCHAR(1000) NOT NULL,
    NgayBinhLuan DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_BinhLuan_BaiDang FOREIGN KEY (MaBaiDang) REFERENCES BaiDang_GocTroChuyen(MaBaiDang) ON DELETE CASCADE,
    CONSTRAINT FK_BinhLuan_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- 19. BẢNG TIN NHẮN HỖ TRỢ (Live Chat Messages)
CREATE TABLE TinNhanHoTro (
    MaTinNhan INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NULL,
    HoTenKhach NVARCHAR(100) NOT NULL,
    SdtKhach VARCHAR(20) NOT NULL,
    NoiDung NVARCHAR(MAX) NOT NULL,
    PhiaShopTraLoi NVARCHAR(MAX) NULL,
    DaXem BIT DEFAULT 0,
    NgayGui DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_TinNhan_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- 20. BẢNG BANNER TRANG CHỦ (Home Banners)
CREATE TABLE Banner (
    MaBanner INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe NVARCHAR(150) NOT NULL,
    PhuDe NVARCHAR(255) NULL,
    HinhAnh NVARCHAR(255) NOT NULL,
    LienKet NVARCHAR(255) DEFAULT '/Flowers.aspx',
    ThuTu INT DEFAULT 1,
    TrangThai BIT DEFAULT 1
);
GO

-- ============================================================================
-- INDEXES CHO HIỆU NĂNG CAO
-- ============================================================================
CREATE INDEX IX_BoHoa_DanhMuc ON BoHoa(MaDanhMuc);
CREATE INDEX IX_BoHoa_Gia ON BoHoa(GiaKhuyenMai, GiaGoc);
CREATE INDEX IX_BoHoa_LuotBan ON BoHoa(SoLuotBan DESC);
CREATE INDEX IX_DonHang_NguoiDung ON DonHang(MaNguoiDung);
CREATE INDEX IX_DonHang_TrangThai ON DonHang(TrangThaiDonHang);
CREATE INDEX IX_DonHang_NgayTao ON DonHang(NgayTao DESC);
CREATE INDEX IX_ChiTietDonHang_DonHang ON ChiTietDonHang(MaDonHang);
GO

-- ============================================================================
-- VIEWS BÁO CÁO VÀ THỐNG KÊ
-- ============================================================================
CREATE VIEW vw_BaoCaoDoanhThuTheoNgayThang AS
SELECT 
    CAST(NgayTao AS DATE) AS Ngay,
    YEAR(NgayTao) AS Nam,
    MONTH(NgayTao) AS Thang,
    COUNT(MaDonHang) AS SoLuongDon,
    SUM(CASE WHEN TrangThaiDonHang = N'HOAN_TAT' THEN TongThanhToan ELSE 0 END) AS DoanhThuThucTe,
    SUM(TongThanhToan) AS TongGiaTriDon
FROM DonHang
GROUP BY CAST(NgayTao AS DATE), YEAR(NgayTao), MONTH(NgayTao);
GO

CREATE VIEW vw_TopBoHoaBanChay AS
SELECT 
    b.MaBoHoa,
    b.TenBoHoa,
    b.HinhAnhChinh,
    b.GiaGoc,
    ISNULL(b.GiaKhuyenMai, b.GiaGoc) AS GiaHienTai,
    dm.TenDanhMuc,
    ISNULL(SUM(ct.SoLuong), 0) AS TongSoLuongBan,
    ISNULL(SUM(ct.ThanhTien), 0) AS TongDoanhThuHoa
FROM BoHoa b
INNER JOIN DanhMuc dm ON b.MaDanhMuc = dm.MaDanhMuc
LEFT JOIN ChiTietDonHang ct ON b.MaBoHoa = ct.MaBoHoa
LEFT JOIN DonHang dh ON ct.MaDonHang = dh.MaDonHang AND dh.TrangThaiDonHang = N'HOAN_TAT'
WHERE b.DaXoa = 0
GROUP BY b.MaBoHoa, b.TenBoHoa, b.HinhAnhChinh, b.GiaGoc, b.GiaKhuyenMai, dm.TenDanhMuc;
GO

CREATE VIEW vw_ThongKeDonHangVaKhachHang AS
SELECT 
    (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = N'CHO_XAC_NHAN') AS DonChoXacNhan,
    (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = N'DANG_CAM_HOA') AS DonDangCamHoa,
    (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = N'DANG_GIAO') AS DonDangGiao,
    (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = N'HOAN_TAT') AS DonHoanTat,
    (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = N'DA_HUY') AS DonDaHuy,
    (SELECT COUNT(*) FROM NguoiDung nd INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro WHERE vt.TenVaiTro = N'KhachHang') AS TongKhachHang,
    (SELECT ISNULL(SUM(TongThanhToan), 0) FROM DonHang WHERE TrangThaiDonHang = N'HOAN_TAT') AS TongDoanhThuToanShop;
GO

-- ============================================================================
-- STORED PROCEDURES
-- ============================================================================
CREATE PROCEDURE sp_BaoCaoDoanhThu
    @TuNgay DATE = NULL,
    @DenNgay DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;
    SELECT 
        CAST(NgayTao AS DATE) AS Ngay,
        COUNT(MaDonHang) AS TongDon,
        SUM(CASE WHEN TrangThaiDonHang = N'HOAN_TAT' THEN TongThanhToan ELSE 0 END) AS DoanhThu,
        SUM(CASE WHEN TrangThaiDonHang = N'DA_HUY' THEN 1 ELSE 0 END) AS DonHuy
    FROM DonHang
    WHERE (@TuNgay IS NULL OR CAST(NgayTao AS DATE) >= @TuNgay)
      AND (@DenNgay IS NULL OR CAST(NgayTao AS DATE) <= @DenNgay)
    GROUP BY CAST(NgayTao AS DATE)
    ORDER BY Ngay DESC;
END
GO

CREATE PROCEDURE sp_TopHoaBanChay
    @TopN INT = 5
AS
BEGIN
    SET NOCOUNT ON;
    SELECT TOP (@TopN) *
    FROM vw_TopBoHoaBanChay
    ORDER BY TongSoLuongBan DESC;
END
GO

CREATE PROCEDURE sp_KiemTraVaApDungMaGiamGia
    @Code VARCHAR(30),
    @TongTienHang DECIMAL(18,0),
    @HopLe BIT OUTPUT,
    @SoTienGiam DECIMAL(18,0) OUTPUT,
    @ThongBao NVARCHAR(255) OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @MaGiamGia INT, @PhanTram INT, @ToiDa DECIMAL(18,0), @ToiThieu DECIMAL(18,0), @SoLuong INT, @DaDung INT, @NgayHet DATETIME, @TrangThai BIT;
    
    SELECT 
        @MaGiamGia = MaGiamGia,
        @PhanTram = PhanTramGiam,
        @ToiDa = SoTienGiamToiDa,
        @ToiThieu = DonHangToiThieu,
        @SoLuong = SoLuong,
        @DaDung = DaDung,
        @NgayHet = NgayKetThuc,
        @TrangThai = TrangThai
    FROM MaGiamGia
    WHERE Code = @Code;

    IF @MaGiamGia IS NULL OR @TrangThai = 0
    BEGIN
        SET @HopLe = 0;
        SET @SoTienGiam = 0;
        SET @ThongBao = N'Mã ưu đãi không tồn tại hoặc đã bị khóa!';
        RETURN;
    END

    IF GETDATE() > @NgayHet
    BEGIN
        SET @HopLe = 0;
        SET @SoTienGiam = 0;
        SET @ThongBao = N'Mã ưu đãi này đã hết hạn sử dụng!';
        RETURN;
    END

    IF @DaDung >= @SoLuong
    BEGIN
        SET @HopLe = 0;
        SET @SoTienGiam = 0;
        SET @ThongBao = N'Mã ưu đãi đã hết lượt áp dụng!';
        RETURN;
    END

    IF @TongTienHang < @ToiThieu
    BEGIN
        SET @HopLe = 0;
        SET @SoTienGiam = 0;
        SET @ThongBao = N'Đơn hàng chưa đạt giá trị tối thiểu ' + FORMAT(@ToiThieu, '#,##0') + N' đ để áp dụng mã!';
        RETURN;
    END

    DECLARE @GiamTam DECIMAL(18,0) = (@TongTienHang * @PhanTram) / 100;
    IF @ToiDa > 0 AND @GiamTam > @ToiDa
        SET @GiamTam = @ToiDa;

    SET @HopLe = 1;
    SET @SoTienGiam = @GiamTam;
    SET @ThongBao = N'Áp dụng mã thành công! Bạn được giảm ' + FORMAT(@GiamTam, '#,##0') + N' đ.';
END
GO

-- ============================================================================
-- DỮ LIỆU MẪU (SEED DATA) TIẾNG VIỆT HOÀN CHỈNH
-- ============================================================================

-- 1. VAI TRÒ
SET IDENTITY_INSERT VaiTro ON;
INSERT INTO VaiTro (MaVaiTro, TenVaiTro, MoTa) VALUES
(1, N'Admin', N'Quản trị viên toàn quyền hệ thống HAUTE Flowers'),
(2, N'NhanVien', N'Nhân viên tiếp nhận đơn, cắm hoa và giao nhận'),
(3, N'KhachHang', N'Khách hàng mua hoa trực tuyến');
SET IDENTITY_INSERT VaiTro OFF;
GO

-- 2. NGƯỜI DÙNG
SET IDENTITY_INSERT NguoiDung ON;
INSERT INTO NguoiDung (MaNguoiDung, HoTen, SoDienThoai, MatKhauHash, Salt, Email, DiaChi, DiemTichLuy, MaVaiTro, TrangThai) VALUES
(1, N'Phạm Huỳnh Trâm (Admin)', '0379226372', 'nh1eU9aDuIOD+ztz1Yh0izdtuWnnzuKDQv53OpUS7Rs=', 'HT_SALT_ADMIN_2026', 'phamhuynhtram1104@gmail.com', N'Phường 1, TP. Cao Lãnh, Đồng Tháp', 500, 1, N'HoatDong'),
(2, N'Lê Thảo My', '0901234567', 'aqz/Y6x83pdPxm9L5YfxkAO36PhukewSuS/627Jyoew=', 'HT_SALT_KHACH1_2026', 'thaomy.le@gmail.com', N'Phường 2, TP. Cao Lãnh, Đồng Tháp', 120, 3, N'HoatDong'),
(3, N'Trần Minh Khoa', '0918765432', 'Aa+fehQ8UAaq5uDrEMs0mNWg1UpnPyEkZ03Wh3pc7gw=', 'HT_SALT_KHACH2_2026', 'minhkhoa.tran@gmail.com', N'Phường Mỹ Phú, TP. Cao Lãnh, Đồng Tháp', 80, 3, N'HoatDong');
SET IDENTITY_INSERT NguoiDung OFF;
GO

-- 3. DANH MỤC HOA
SET IDENTITY_INSERT DanhMuc ON;
INSERT INTO DanhMuc (MaDanhMuc, TenDanhMuc, Slug, MoTa, HinhAnh, ThuTu, TrangThai) VALUES
(1, N'Hoa Cưới & Cầm Tay', 'hoa-cuoi', N'Những đóa hoa tinh khôi dệt nên giây phút thiêng liêng và viên mãn nhất đời người.', '/Content/images/hoa2.jpg', 1, 1),
(2, N'Hoa Sinh Nhật Rạng Rỡ', 'hoa-sinh-nhat', N'Sắc màu tươi vui gửi gắm lời chúc tuổi mới ngập tràn hạnh phúc và may mắn.', '/Content/images/rose.jpg', 2, 1),
(3, N'Hoa Tình Yêu & Valentine', 'hoa-tinh-yeu', N'Ngôn từ của trái tim thầm thì qua từng cánh hồng nhung và mẫu đơn e ấp.', '/Content/images/banner.png', 3, 1),
(4, N'Hoa Khai Trương Hồng Phát', 'hoa-khai-truong', N'Sắc vàng kim và đỏ thắm chúc tài lộc, khởi đầu hanh thông và phát đạt vạn niên.', '/Content/images/hoa4.jpg', 4, 1),
(5, N'Hoa Tốt Nghiệp Tươi Sáng', 'hoa-tot-nghiep', N'Hướng dương rực rỡ tiếp thêm niềm tin và khát vọng vươn xa trên con đường mới.', '/Content/images/hoa3.jpg', 5, 1),
(6, N'Hoa Tri Ân Thầy Cô & Mẹ', 'hoa-tri-an', N'Lòng biết ơn sâu nặng gói trọn trong sắc cẩm tú cầu và cẩm chướng thanh khiết.', '/Content/images/hoa2.jpg', 6, 1),
(7, N'Hoa Cảm Ơn & Xin Lỗi', 'hoa-cam-on', N'Lời chân thành gửi gắm sự thấu hiểu, hàn gắn và sẻ chia những dịu dàng.', '/Content/images/rose.jpg', 7, 1),
(8, N'Hoa Chia Buồn Tinh Khôi', 'hoa-chia-buon', N'Sắc trắng thanh tịnh sẻ chia niềm tiếc thương và nguyện cầu bình yên nơi cõi vĩnh hằng.', '/Content/images/banner2.png', 8, 1),
(9, N'Hoa Để Bàn & Hộp Hoa Sang Trọng', 'hoa-de-ban', N'Điểm nhấn nghệ thuật cho không gian sống, bàn làm việc và tiệc trà tao nhã.', '/Content/images/hoa3.jpg', 9, 1),
(10, N'Hoa Thiết Kế Độc Bản (Bespoke)', 'hoa-bespoke', N'Tác phẩm hoa cắm theo câu chuyện riêng biệt của chính bạn.', '/Content/images/banner.png', 10, 1);
SET IDENTITY_INSERT DanhMuc OFF;
GO

-- 4. BẢNG LOÀI HOA (15 loài hoa đặc sắc kèm ý nghĩa)
SET IDENTITY_INSERT LoaiHoa ON;
INSERT INTO LoaiHoa (MaLoaiHoa, TenLoaiHoa, TenKhoaHoc, YNghia, MauSacChinh, HuongDanBaoQuanRieng, HinhAnh) VALUES
(1, N'Hoa Hồng O''Hara', 'Rosa Pink O''Hara', N'Tình yêu thuần khiết, ngọt ngào, lãng mạn kiểu Pháp và hương thơm say đắm lòng người.', N'Hồng phấn pastel', N'Cắt chéo gốc 45 độ ngập trong nước ấm nhẹ, tỉa sạch lá dưới mực nước cắm.', '/Content/images/rose.jpg'),
(2, N'Hoa Hồng Juliet', 'Rosa Sweet Juliet', N'Được mệnh danh là nàng hoa triệu đô, biểu trưng cho sự thanh lịch, quý phái và lời hẹn ước trăm năm.', N'Cam đào nhẹ', N'Giữ trong phòng nhiệt độ 20-24 độ C, tránh để quạt gió phả trực tiếp vào cánh hoa.', '/Content/images/rose.jpg'),
(3, N'Hoa Hồng Ecuador Đỏ', 'Rosa Ecuador Red', N'Tình yêu mãnh liệt, nồng cháy, lòng chung thủy son sắt vượt qua mọi thử thách thời gian.', N'Đỏ nhung', N'Cần nhiều nước, nên thay nước sạch 1 lần mỗi ngày và dùng thêm gói dưỡng hoa.', '/Content/images/rose.jpg'),
(4, N'Hoa Mẫu Đơn Peony', 'Paeonia Lactiflora', N'Biểu tượng của sự vương giả, phú quý, sắc đẹp tuyệt mỹ và hôn nhân hạnh phúc viên mãn.', N'Hồng thạch anh / Trắng kem', N'Khi hoa còn búp, cắm nước ấm để hoa dễ bung nở; khi đã nở, đặt nơi thoáng mát.', '/Content/images/hoa2.jpg'),
(5, N'Hoa Tulip Hà Lan', 'Tulipa Gesneriana', N'Tình yêu hoàn hảo, sự tươi mới, niềm kiêu hãnh và lời tỏ tình ngọt ngào đầu xuân.', N'Trắng tinh / Hồng / Vàng', N'Tulip rất ưa nước lạnh; có thể thả 1-2 viên đá lạnh vào bình để cuống hoa đứng thẳng.', '/Content/images/hoa2.jpg'),
(6, N'Hoa Cẩm Tú Cầu', 'Hydrangea Macrophylla', N'Lòng biết ơn chân thành, sự thấu hiểu sâu sắc và vẻ đẹp tròn đầy viên mãn.', N'Xanh ngọc / Hồng phớt / Tím pastel', N'Cẩm tú cầu hút nước qua cả cánh hoa; có thể xịt sương nhẹ lên cánh vào sáng sớm.', '/Content/images/hoa2.jpg'),
(7, N'Hoa Hướng Dương', 'Helianthus Annuus', N'Niềm tin kiên định, sự lạc quan, hy vọng tương lai rực rỡ và luôn hướng về ánh mặt trời.', N'Vàng ấm rạng rỡ', N'Thân hoa xốp mềm, chỉ nên cho nước ngập khoảng 5-7cm gốc để tránh bị úng thân.', '/Content/images/hoa4.jpg'),
(8, N'Hoa Baby Trắng', 'Gypsophila Paniculata', N'Tình yêu ngây thơ, sự tinh khôi vĩnh cửu, như hàng triệu vì sao nhỏ lấp lánh sưởi ấm tâm hồn.', N'Trắng tuyết', N'Cắm cạn nước hoặc phơi ngược cuống để làm hoa khô lưu giữ nhiều năm.', '/Content/images/hoa3.jpg'),
(9, N'Hoa Cát Tường', 'Eustoma Grandiflorum', N'Sự may mắn, êm đềm, thanh nhã và một cuộc sống vạn sự cát tường, hạnh phúc.', N'Tím viền trắng / Xanh bơ / Hồng', N'Cắt bỏ những bông hoa tàn sớm để dưỡng chất tập trung nuôi các nụ hoa kế bên.', '/Content/images/hoa3.jpg'),
(10, N'Hoa Thược Dược', 'Dahlia Pinnata', N'Sự kiêu hãnh, phẩm giá cao quý, nét duyên dáng hoài niệm và sự gắn kết trường cửu.', N'Cam san hô / Đỏ rượu vang', N'Rất nhạy cảm với vi khuẩn trong nước, cần vệ sinh bình hoa thật sạch trước khi cắm.', '/Content/images/hoa4.jpg'),
(11, N'Hoa Cúc Tana', 'Matricaria Chamomilla', N'Nét ngây ngô trong trẻo, tình bạn bền lâu, nụ cười tươi tắn xua tan muộn phiền thường nhật.', N'Trắng nhụy vàng', N'Loài hoa đồng nội mộc mạc, rất bền và dễ chăm, tươi từ 7-10 ngày.', '/Content/images/hoa3.jpg'),
(12, N'Hoa Phi Yến', 'Delphinium Elatum', N'Sự thanh cao, nhẹ nhàng, niềm tin yêu dịu dàng và nét phóng khoáng đầy tự do.', N'Xanh da trời hiếm có', N'Thân cao nên dùng bình gốm nặng để giữ thăng bằng, tránh đổ ngã.', '/Content/images/hoa2.jpg'),
(13, N'Hoa Thạch Thảo Tím', 'Aster Amellus', N'Tình yêu thầm lặng, lời hẹn ước thủy chung, nét đẹp dịu dàng của người con gái miền Tây.', N'Tím biếc hoài niệm', N'Cắt tỉa bớt lá để nước cắm không bị hôi, thay nước mỗi 2 ngày.', '/Content/images/hoa2.jpg'),
(14, N'Lan Hồ Điệp', 'Phalaenopsis Orchid', N'Sự vương giả quyền quý, tài lộc dồi dào, vượng khí phong thủy và nét đẹp vĩnh cửu.', N'Trắng ngọc / Tím huế', N'Tưới nhẹ vào gốc, không xịt nước trực tiếp lên nhụy hoa để hoa tươi trên 1 tháng.', '/Content/images/banner2.png'),
(15, N'Hoa Đồng Tiền', 'Gerbera Jamesonii', N'Tài lộc sung túc, niềm vui rạng rỡ, sự may mắn hanh thông trong mọi công việc.', N'Đỏ / Cam / Vàng nắng', N'Cuống hoa có lông tơ dễ úng, cắm nước ngập khoảng 3-5cm và nhỏ 1 giọt chanh vào nước.', '/Content/images/hoa4.jpg');
SET IDENTITY_INSERT LoaiHoa OFF;
GO

-- 5. BẢNG BÓ HOA (22 tác phẩm hoa luxury)
SET IDENTITY_INSERT BoHoa ON;
INSERT INTO BoHoa (MaBoHoa, MaDanhMuc, TenBoHoa, Slug, MoTaNgan, MoTaChiTiet, YNghiaTongThe, GiaGoc, GiaKhuyenMai, HinhAnhChinh, Nhan, KichThuoc, DipPhuHop, HuongDanBaoQuan, SoLuongTon, SoLuotXem, SoLuotBan) VALUES
(1, 3, N'Rose Bouquet - Nàng Thơ O''Hara', 'rose-bouquet', 
 N'Bó hoa hồng O''Hara kiểu vườn Anh Quốc phối cùng nhài trắng và hoa cát tường bồng bềnh.', 
 N'Rose Bouquet mang vẻ đẹp kiêu sa của phong cách cắm hoa vườn Châu Âu đương đại. Từng bông hồng Pink O''Hara tuyển chọn từ Đà Lạt nở bung cánh xếp lớp dày dặn, tỏa hương thơm ngát say đắm. Điểm xuyết cùng nhài rủ và cát tường phớt hồng, bó hoa được bọc bằng giấy kraft mộc mạc và nơ ruy băng lụa mềm mại.', 
 N'Gửi gắm tình yêu ngọt ngào, sâu lắng và sự trân trọng tuyệt đối dành cho người phụ nữ bạn yêu thương nhất.', 
 1009000, 899000, '/Content/images/rose.jpg', N'Bestseller', N'Cao 55cm, Rộng 45cm', N'Sinh nhật, Tỏ tình, Kỷ niệm ngày cưới', N'Tưới 100ml nước vào gốc mút hằng ngày, để nơi râm mát.', 45, 1250, 86),

(2, 3, N'Dream Symphony - Giao Hưởng Mộng Mơ', 'dream-symphony', 
 N'Giai điệu rực rỡ của những đóa hoa pastel, hoa hồng ngoại và phi yến xanh hiếm có.', 
 N'Dream Symphony là sự hòa tấu diệu kỳ của sắc xanh da trời từ phi yến, sắc hồng phấn dịu êm của hoa hồng và nét trong trẻo của hoa baby trắng. Tác phẩm mang đến cảm giác thư thái, nhẹ nhàng như lạc bước vào khu vườn cổ tích buổi sớm mai.', 
 N'Đại diện cho những giấc mơ đẹp, niềm hy vọng và lời hứa chở che bình yên suốt tháng năm.', 
 1250000, 1009000, '/Content/images/hoa2.jpg', N'Bestseller', N'Cao 60cm, Rộng 48cm', N'Sinh nhật, Cảm ơn, Chúc mừng', N'Đặt nơi thoáng mát, phun sương nhẹ lên cánh hoa.', 30, 980, 52),

(3, 2, N'Jardin Trianon - Vườn Hoa Hoàng Gia', 'jardin-trianon', 
 N'Sự kết hợp tinh tế giữa sắc hoa vàng óng, cát tường trắng và lá khuynh diệp thơm mát.', 
 N'Lấy cảm hứng từ khu vườn Trianon lãng mạn nơi cung điện Versailles nước Pháp. Bó hoa tôn vinh sắc vàng ấm áp của những bông hồng hoàng gia quyện cùng sắc xanh dịu mắt của lá bạc, mang lại nguồn năng lượng tích cực và tươi sáng cho không gian.', 
 N'Biểu tượng của tình bạn bền chặt, sự kính trọng và lời chúc vạn sự như ý.', 
 1150000, 1009000, '/Content/images/hoa3.jpg', N'Bestseller', N'Cao 50cm, Rộng 42cm', N'Sinh nhật bạn bè, Tri ân thầy cô, Hoa để bàn', N'Cắt cuống 45 độ, thay nước sạch mỗi ngày.', 35, 870, 48),

(4, 4, N'Soleil Voreu - Vạt Nắng Mặt Trời', 'soleil-voreu', 
 N'Bó hoa tràn đầy sức sống với hoa hồng vàng rực rỡ, hướng dương và hoa dại đồng nội.', 
 N'Soleil Voreu tựa như vạt nắng ấm áp soi rọi tâm hồn. Tác phẩm hội tụ những đóa hoa rực rỡ nhất đón nắng sớm, được gói khéo léo trong tông giấy xám tro làm bật lên sắc hoa kiêu hãnh.', 
 N'Mang đến nguồn sinh khí dồi dào, lời chúc phát tài phát lộc và tương lai rạng ngời.', 
 1350000, 1009000, '/Content/images/hoa4.jpg', N'Bestseller', N'Cao 65cm, Rộng 50cm', N'Khai trương, Tốt nghiệp, Chúc mừng thăng chức', N'Tránh ánh nắng gắt trực tiếp, thêm nước đầy đủ.', 40, 1100, 64),

(5, 3, N'Dạ Khúc Tình Yêu - Serenade of Love', 'da-khuc-tinh-yeu', 
 N'Hoa hồng Ecuador đỏ nhung phối hoa bi trắng tinh tế bọc giấy đen huyền bí sang trọng.', 
 N'Dạ Khúc Tình Yêu là biểu tượng bất diệt của tình yêu đắm say và nồng nhiệt. Những bông hồng đỏ Ecuador cỡ đại nhập khẩu cánh dày như nhung hòa cùng hàng trăm bông hoa bi trắng li ti như dải ngân hà lấp lánh.', 
 N'Lời khẳng định tình yêu duy nhất và vĩnh cửu không bao giờ phai nhạt.', 
 1590000, 1390000, '/Content/images/rose.jpg', N'Next Day Available', N'Cao 60cm, Rộng 50cm', N'Valentine 14/2, Cầu hôn, Kỷ niệm ngày yêu', N'Thay nước bình mỗi ngày, pha thêm 1 gói dưỡng hoa kèm theo.', 25, 760, 39),

(6, 1, N'Bạch Ngọc Duyên Dáng - White Pearl Wedding', 'bach-ngoc-duyen-dang', 
 N'Bó hoa cưới cầm tay cô dâu bằng hoa mẫu đơn trắng, tulip và hoa linh lan cao cấp.', 
 N'Tác phẩm hoa cưới cầm tay cô dâu mang phong cách hoàng gia tinh tế. Sắc trắng thuần khiết của mẫu đơn và tulip được cố định bằng dải ruy băng lụa tơ tằm mềm mại, tôn vinh vẻ đẹp thánh thiện của cô dâu trong ngày trọng đại.', 
 N'Khởi đầu cho một hành trình hôn nhân viên mãn, son sắt và tràn đầy phúc lành.', 
 1890000, 1690000, '/Content/images/banner2.png', N'Next Day Available', N'Cao 40cm, Rộng 35cm', N'Hoa cưới, Lễ đính hôn, Chụp ảnh cưới', N'Bảo quản trong ngăn mát 18 độ C trước giờ làm lễ.', 15, 620, 28),

(7, 5, N'Ánh Nắng Ban Mai - Morning Sunshine', 'anh-nang-ban-mai', 
 N'Bó hoa hướng dương 5 bông rạng ngời phối cùng cúc tana và thược dược rực rỡ.', 
 N'Bó hoa dành riêng cho ngày lễ tốt nghiệp và khởi đầu mới. Sắc vàng của hướng dương và trắng tinh khôi của cúc tana mang đến nụ cười rạng rỡ và niềm tin son sắt vào tương lai.', 
 N'Chúc bạn luôn vững tin, tự tin tỏa sáng trên con đường chinh phục ước mơ.', 
 750000, 650000, '/Content/images/hoa4.jpg', N'Bestseller', N'Cao 55cm, Rộng 40cm', N'Lễ tốt nghiệp, Động viên, Kỷ niệm', N'Cắm vào bình nước ngập 5cm, cắt vát gốc.', 50, 1320, 95),

(8, 6, N'Khúc Ca Tri Ân - Hymn of Gratitude', 'khuc-ca-tri-an', 
 N'Bó cẩm tú cầu xanh ngọc dịu mát kết hợp hoa hồng kem dâu và cát tường trang nhã.', 
 N'Bó hoa được thiết kế riêng để tỏ lòng biết ơn sâu sắc đến mẹ, đến thầy cô giáo kính yêu. Tông màu xanh pastel và hồng phấn mang lại cảm giác bình yên, ấm áp và thanh thản.', 
 N'Gửi trọn lòng biết ơn, sự tôn kính và lời chúc sức khỏe bình an vạn dặm.', 
 850000, 750000, '/Content/images/hoa2.jpg', N'Mới', N'Cao 52cm, Rộng 42cm', N'Ngày 20/10, 8/3, 20/11, Ngày của Mẹ', N'Phun sương nhẹ lên cánh cẩm tú cầu mỗi ngày.', 30, 540, 31),

(9, 2, N'Tinh Khôi Dịu Dàng - Pure Innocence', 'tinh-khoi-diu-dang', 
 N'Bó hoa cúc Tana thuần khiết bọc giấy báo cổ điển Vintage phong cách Hàn Quốc.', 
 N'Những bông cúc Tana nhỏ nhắn như nụ cười của thiếu nữ tuổi đôi mươi. Thiết kế mộc mạc mang hơi thở của cánh đồng châu Âu ngập tràn hương hoa và gió nhẹ.', 
 N'Tình bạn trong sáng, sự giản dị và lời chúc an yên mỗi ngày.', 
 490000, 420000, '/Content/images/hoa3.jpg', N'Flash Sale', N'Cao 45cm, Rộng 35cm', N'Sinh nhật bạn thân, Chụp ảnh, Tặng hàng ngày', N'Loài hoa rất bền, chỉ cần thay nước sạch 2 ngày 1 lần.', 60, 1580, 112),

(10, 3, N'Nàng Thơ Xứ Paris - Parisian Muse', 'nang-tho-xu-paris', 
 N'Sự hòa quyện tuyệt đỉnh giữa hoa hồng Juliet cam đào và hoa mẫu đơn hồng kiêu hãnh.', 
 N'Bó hoa mang đậm tinh thần Haute Couture của kinh đô ánh sáng Paris. Sắc cam đào ngọt lịm kết hợp mẫu đơn bồng bềnh tựa như một bức tranh nghệ thuật lay động mọi giác quan.', 
 N'Tôn vinh khí chất thanh tao, vẻ đẹp độc bản và sự mê hoặc của người phụ nữ.', 
 1750000, 1550000, '/Content/images/banner.png', N'Bestseller', N'Cao 58cm, Rộng 46cm', N'Kỷ niệm ngày cưới, Sinh nhật sếp nữ, Tỏ tình', N'Giữ trong phòng máy lạnh, tránh luồng gió mạnh.', 20, 890, 45),

(11, 4, N'Rực Rỡ Sắc Son - Crimson Passion', 'ruc-ro-sac-son', 
 N'Kệ hoa khai trương chân gỗ cao cấp với hoa hồng môn đỏ, thiên điểu và đồng tiền.', 
 N'Kệ hoa sang trọng chúc mừng lễ khai trương, khánh thành công ty. Tông đỏ son và vàng kim chủ đạo tượng trưng cho may mắn, khởi đầu hanh thông và tài lộc dồi dào.', 
 N'Chúc doanh nghiệp hồng phát, mã đáo thành công và thịnh vượng bền vững.', 
 2200000, 1950000, '/Content/images/hoa4.jpg', N'Next Day Available', N'Cao 170cm, Rộng 80cm', N'Khai trương công ty, Khánh thành, Sự kiện', N'Châm nước vào miếng xốp cắm hoa 2 lần mỗi ngày.', 15, 670, 24),

(12, 7, N'Lời Thì Thầm Của Biển - Ocean Whisper', 'loi-thi-tham-cua-bien', 
 N'Bó hoa sắc xanh lam biển cả hiếm có từ hoa phi yến, hồng trắng và tú cầu xanh.', 
 N'Màu xanh ngắt của biển khơi mang đến sự bình yên, xoa dịu những lo âu và làm dịu mát tâm hồn. Bó hoa là món quà hoàn hảo để nói lời xin lỗi chân thành hoặc gửi lời cảm ơn sâu sắc.', 
 N'Sự thấu hiểu, lời xin lỗi dịu dàng và mong ước một mối quan hệ gắn bó bền chặt.', 
 1290000, 1150000, '/Content/images/hoa2.jpg', N'Mới', N'Cao 55cm, Rộng 45cm', N'Xin lỗi, Cảm ơn, Làm hòa, Sinh nhật nam giới', N'Để nơi thoáng khí, châm nước đều đặn.', 25, 430, 19),

(13, 9, N'Hộp Hoa Trái Tim - Sweet Heart Box', 'hop-hoa-trai-tim', 
 N'Hộp hoa trái tim cao cấp phủ đầy 33 bông hồng đỏ và chocolate Bỉ thượng hạng.', 
 N'Hộp hoa nhung đỏ hình trái tim sang trọng, bên trong là 33 bông hồng đỏ tượng trưng cho tình yêu sâu đậm, đi kèm thông điệp viết tay trên giấy nến cổ điển.', 
 N'33 bông hồng mang thông điệp: Anh yêu em với trọn vẹn trái tim và tâm hồn.', 
 1450000, 1290000, '/Content/images/rose.jpg', N'Bestseller', N'Hộp đường kính 35cm', N'Valentine, Cầu hôn, Sinh nhật người yêu', N'Xịt nước nhẹ vào gốc hoa mỗi sáng.', 30, 920, 58),

(14, 9, N'Bình Hoa Hoàng Kim - Golden Serenity', 'binh-hoa-hoang-kim', 
 N'Bình gốm hoa tươi cắm nghệ thuật để bàn tiệc với lan hồ điệp và hoa thược dược.', 
 N'Bình hoa gốm thủ công men rạn cắm phối lan hồ điệp trắng và các loại hoa dại tao nhã. Phù hợp đặt tại phòng khách biệt thự, sảnh lễ tân khách sạn hoặc bàn ăn sang trọng.', 
 N'Vượng khí phong thủy, thu hút tài lộc và nâng tầm không gian sống đẳng cấp.', 
 2500000, 2200000, '/Content/images/banner.png', N'Next Day Available', N'Cao 70cm, Rộng 55cm', N'Tân gia, Khai trương, Trang trí phòng khách', N'Thay nước bình gốm 3 ngày 1 lần.', 10, 510, 18),

(15, 2, N'Giấc Mộng Mùa Xuân - Spring Reverie', 'giac-mong-mua-xuan', 
 N'Bó hoa tulip hồng nhập khẩu kết hợp hoa cát tường và hoa cúc calimero xanh.', 
 N'Mang cả hơi thở mùa xuân Châu Âu về bên khung cửa sổ. Những bông tulip hé nở e ấp đong đầy sức sống của tuổi trẻ và tình yêu tươi đẹp.', 
 N'Lời chúc khởi đầu mới suôn sẻ, tràn ngập may mắn và rạng rỡ niềm vui.', 
 1190000, 990000, '/Content/images/hoa2.jpg', N'Flash Sale', N'Cao 50cm, Rộng 40cm', N'Sinh nhật, Chúc mừng, Tặng bạn gái', N'Bỏ đá lạnh vào bình cắm để giữ cành tulip thẳng đứng.', 35, 780, 42),

(16, 10, N'Bespoke Cao Lãnh - Sen Hồng & Cúc Tana', 'bespoke-cao-lanh', 
 N'Thiết kế độc bản mang hơi thở xứ sen Đồng Tháp phối cùng hoa hồng ngoại kiêu sa.', 
 N'Sự giao thoa tuyệt mỹ giữa hồn hoa dân tộc từ đầm sen Đồng Tháp và vẻ đẹp hiện đại của các loài hoa ngoại nhập. Tác phẩm độc bản mang đậm dấu ấn quê hương Cao Lãnh nghĩa tình.', 
 N'Nét đẹp thuần hậu, tao nhã, đậm tình quê hương và tình cảm chân thành sâu nặng.', 
 1600000, 1390000, '/Content/images/banner2.png', N'Bestseller', N'Cao 65cm, Rộng 48cm', N'Tặng đối tác, Khách quý, Sự kiện ngoại giao', N'Dùng nước sạch tự nhiên, để nơi trang trọng.', 20, 1150, 67),

(17, 3, N'Mùa Yêu Đầu - First Love Symphony', 'mua-yeu-dau', 
 N'Bó hoa hồng phấn ngọt ngào ôm trọn bởi giấy bồng bềnh công chúa và ngọc trai.', 
 N'Tựa như những rung động trong trẻo của mối tình đầu. Bó hoa mềm mại với 19 đóa hồng baby và lớp voan trắng tinh khôi khiến trái tim mọi cô gái rung động.', 
 N'19 bông hồng tượng trưng cho tình yêu thủy chung, cùng em đi đến cuối con đường.', 
 890000, 790000, '/Content/images/rose.jpg', N'Bestseller', N'Cao 50cm, Rộng 42cm', N'Tỏ tình, Kỷ niệm 100 ngày yêu, Sinh nhật người yêu', N'Tưới nhẹ vào chân hoa, tránh đụng tay vào cánh hoa non.', 40, 840, 47),

(18, 5, N'Vươn Xa Khát Vọng - Soaring Dreams', 'vuon-xa-khat-vong', 
 N'Bó hoa cúc mẫu đơn cam phối hướng dương và lá xẻ nhiệt đới cá tính mạnh mẽ.', 
 N'Thiết kế hiện đại, năng động mang phong cách phóng khoáng. Thích hợp dành tặng các bạn trẻ tốt nghiệp hoặc bắt đầu khởi nghiệp kinh doanh.', 
 N'Chúc bạn kiên cường vượt qua mọi sóng gió để chạm tay tới đỉnh vinh quang.', 
 950000, 850000, '/Content/images/hoa4.jpg', N'Mới', N'Cao 58cm, Rộng 45cm', N'Tốt nghiệp, Động viên, Khai trương nhỏ', N'Cắt cuống xéo và cắm bình nhiều nước.', 30, 490, 22),

(19, 8, N'Miền Cực Lạc - Pure Serenity Wreath', 'mien-cuc-lac-wreath', 
 N'Kệ hoa chia buồn lan hồ điệp trắng, hoa ly trắng và cúc mẫu đơn thanh tịnh.', 
 N'Vòng hoa viếng trang trọng, thanh nhã thể hiện lòng thành kính phân ưu sâu sắc và gửi gắm lời nguyện cầu cho hương linh người quá cố sớm về cõi an lạc.', 
 N'Thành kính phân ưu, sẻ chia nỗi đau và cầu chúc linh hồn thanh thản.', 
 2100000, 1850000, '/Content/images/banner2.png', N'Next Day Available', N'Cao 180cm, Rộng 85cm', N'Kính viếng, Tang lễ, Lễ tưởng niệm', N'Châm nước vào xốp cắm hoa 2 lần mỗi ngày.', 15, 310, 16),

(20, 2, N'Vũ Khúc Mùa Thu - Autumn Melody', 'vu-khuc-mua-thu', 
 N'Tông cam cháy ấm áp của hoa hồng cam Spirit, thược dược và quả thông khô.', 
 N'Khúc ca dịu dàng của trời thu với sắc cam ấm áp mang lại cảm giác sum vầy, hoài niệm và bình yên lạ thường giữa nhịp sống hối hả.', 
 N'Ấm áp, sum vầy và tràn ngập những khoảnh khắc sẻ chia yêu thương.', 
 1150000, 990000, '/Content/images/hoa3.jpg', N'Flash Sale', N'Cao 52cm, Rộng 44cm', N'Sinh nhật mùa thu, Kỷ niệm, Tri ân', N'Để nơi thoáng gió, cắm bình sứ mộc.', 25, 620, 33),

(21, 6, N'Ơn Nghĩa Sinh Thành - Mother''s Grace', 'on-nghia-sinh-thanh', 
 N'Giỏ mây hoa cẩm chướng hồng, hồng phấn O''Hara và baby trắng trang nhã.', 
 N'Chiếc giỏ mây tre đan mộc mạc gói trọn tình yêu thương của người con gửi đến Mẹ. Từng bông hoa tươi tắn thay lời tri ân những hy sinh thầm lặng của Mẹ hiền.', 
 N'Cầu chúc Mẹ luôn bình an, mạnh khỏe và mãi là điểm tựa ấm êm nhất.', 
 980000, 880000, '/Content/images/rose.jpg', N'Bestseller', N'Cao 48cm, Rộng 40cm', N'Ngày của Mẹ, Sinh nhật Mẹ, 8/3, 20/10', N'Tưới nhẹ vào miếng xốp mút 1 lần mỗi ngày.', 35, 940, 56),

(22, 1, N'Hương Sắc Đồng Tháp - Lotus & Peony', 'huong-sac-dong-thap', 
 N'Tác phẩm hoa cưới danh giá kết hợp búp sen quan âm gấp cánh và mẫu đơn nhập khẩu.', 
 N'Thiết kế tôn vinh vẻ đẹp thuần khiết Á Đông kết hợp sự sang trọng phương Tây. Búp sen Quan Âm được những nghệ nhân HAUTE khéo léo gấp từng cánh hoa mềm mại.', 
 N'Một tình yêu thuần khiết, thủy chung và thơm ngát hương đời.', 
 2190000, 1990000, '/Content/images/hoa2.jpg', N'Next Day Available', N'Cao 45cm, Rộng 38cm', N'Hoa cưới truyền thống, Lễ vu quy, Lễ đính hôn', N'Bảo quản mát 16-20 độ C.', 12, 730, 29);
SET IDENTITY_INSERT BoHoa OFF;
GO

-- 6. BẢNG QUAN HỆ BÓ HOA - LOÀI HOA (Chi tiết cấu thành từng bó hoa)
INSERT INTO BoHoa_LoaiHoa (MaBoHoa, MaLoaiHoa, SoLuongCanh, VaiTroHoa) VALUES
-- BoHoa 1: Rose Bouquet (Hồng O'Hara, Cát tường, Baby)
(1, 1, 15, N'Hoa chính'),
(1, 9, 8, N'Hoa phụ'),
(1, 8, 5, N'Điểm xuyết'),

-- BoHoa 2: Dream Symphony (Phi yến, Hồng O'Hara, Tú cầu, Baby)
(2, 12, 6, N'Hoa chính'),
(2, 1, 8, N'Hoa chính'),
(2, 6, 2, N'Hoa phụ'),
(2, 8, 4, N'Điểm xuyết'),

-- BoHoa 3: Jardin Trianon (Hồng Juliet, Cát tường, Cúc tana)
(3, 2, 10, N'Hoa chính'),
(3, 9, 6, N'Hoa phụ'),
(3, 11, 8, N'Điểm xuyết'),

-- BoHoa 4: Soleil Voreu (Hướng dương, Hồng Juliet, Cúc tana)
(4, 7, 5, N'Hoa chính'),
(4, 2, 8, N'Hoa phụ'),
(4, 11, 10, N'Điểm xuyết'),

-- BoHoa 5: Dạ Khúc Tình Yêu (Hồng Ecuador Đỏ, Baby trắng)
(5, 3, 25, N'Hoa chính'),
(5, 8, 10, N'Điểm xuyết'),

-- BoHoa 6: Bạch Ngọc Duyên Dáng (Mẫu đơn, Tulip, Cát tường)
(6, 4, 5, N'Hoa chính'),
(6, 5, 8, N'Hoa chính'),
(6, 9, 6, N'Hoa phụ'),

-- BoHoa 7: Ánh Nắng Ban Mai (Hướng dương, Cúc tana, Thược dược)
(7, 7, 5, N'Hoa chính'),
(7, 11, 12, N'Điểm xuyết'),
(7, 10, 4, N'Hoa phụ'),

-- BoHoa 8: Khúc Ca Tri Ân (Cẩm tú cầu, Hồng O'Hara, Cát tường)
(8, 6, 3, N'Hoa chính'),
(8, 1, 6, N'Hoa phụ'),
(8, 9, 6, N'Điểm xuyết'),

-- BoHoa 9: Tinh Khôi Dịu Dàng (Cúc Tana, Baby trắng)
(9, 11, 20, N'Hoa chính'),
(9, 8, 8, N'Điểm xuyết'),

-- BoHoa 10: Nàng Thơ Xứ Paris (Hồng Juliet, Mẫu đơn, Cát tường)
(10, 2, 12, N'Hoa chính'),
(10, 4, 4, N'Hoa chính'),
(10, 9, 6, N'Hoa phụ'),

-- BoHoa 11: Rực Rỡ Sắc Son (Đồng tiền, Hồng Ecuador, Hướng dương)
(11, 15, 20, N'Hoa chính'),
(11, 3, 15, N'Hoa phụ'),
(11, 7, 5, N'Điểm xuyết'),

-- BoHoa 12: Lời Thì Thầm Của Biển (Phi yến, Tú cầu, Cát tường)
(12, 12, 8, N'Hoa chính'),
(12, 6, 2, N'Hoa chính'),
(12, 9, 6, N'Điểm xuyết'),

-- BoHoa 13: Hộp Hoa Trái Tim (Hồng Ecuador Đỏ, Baby trắng)
(13, 3, 33, N'Hoa chính'),
(13, 8, 6, N'Điểm xuyết'),

-- BoHoa 14: Bình Hoa Hoàng Kim (Lan hồ điệp, Thược dược, Cát tường)
(14, 14, 3, N'Hoa chính'),
(14, 10, 8, N'Hoa phụ'),
(14, 9, 6, N'Điểm xuyết'),

-- BoHoa 15: Giấc Mộng Mùa Xuân (Tulip Hà Lan, Cát tường, Baby)
(15, 5, 12, N'Hoa chính'),
(15, 9, 6, N'Hoa phụ'),
(15, 8, 4, N'Điểm xuyết'),

-- BoHoa 16: Bespoke Cao Lãnh (Hồng O'Hara, Cúc Tana, Thạch thảo)
(16, 1, 10, N'Hoa chính'),
(16, 11, 10, N'Hoa phụ'),
(16, 13, 8, N'Điểm xuyết'),

-- BoHoa 17: Mùa Yêu Đầu (Hồng O'Hara, Baby trắng)
(17, 1, 19, N'Hoa chính'),
(17, 8, 8, N'Điểm xuyết'),

-- BoHoa 18: Vươn Xa Khát Vọng (Hướng dương, Thược dược, Cát tường)
(18, 7, 5, N'Hoa chính'),
(18, 10, 6, N'Hoa phụ'),
(18, 9, 6, N'Điểm xuyết'),

-- BoHoa 19: Miền Cực Lạc (Lan hồ điệp, Cát tường, Baby)
(19, 14, 2, N'Hoa chính'),
(19, 9, 15, N'Hoa phụ'),
(19, 8, 10, N'Điểm xuyết'),

-- BoHoa 20: Vũ Khúc Mùa Thu (Hồng Juliet, Thược dược, Hướng dương)
(20, 2, 8, N'Hoa chính'),
(20, 10, 6, N'Hoa phụ'),
(20, 7, 3, N'Điểm xuyết'),

-- BoHoa 21: Ơn Nghĩa Sinh Thành (Hồng O'Hara, Cát tường, Baby)
(21, 1, 12, N'Hoa chính'),
(21, 9, 8, N'Hoa phụ'),
(21, 8, 6, N'Điểm xuyết'),

-- BoHoa 22: Hương Sắc Đồng Tháp (Mẫu đơn, Hồng Juliet, Cát tường)
(22, 4, 6, N'Hoa chính'),
(22, 2, 8, N'Hoa phụ'),
(22, 9, 6, N'Điểm xuyết');
GO

-- 7. THƯ VIỆN HÌNH ẢNH CHI TIẾT BÓ HOA
INSERT INTO HinhAnhBoHoa (MaBoHoa, DuongDanAnh, LaAnhChinh, ThuTu) VALUES
(1, '/Content/images/rose.jpg', 1, 1),
(1, '/Content/images/hoa2.jpg', 0, 2),
(1, '/Content/images/banner.png', 0, 3),
(2, '/Content/images/hoa2.jpg', 1, 1),
(2, '/Content/images/hoa3.jpg', 0, 2),
(3, '/Content/images/hoa3.jpg', 1, 1),
(3, '/Content/images/hoa4.jpg', 0, 2),
(4, '/Content/images/hoa4.jpg', 1, 1),
(4, '/Content/images/banner2.png', 0, 2),
(5, '/Content/images/rose.jpg', 1, 1),
(5, '/Content/images/banner.png', 0, 2);
GO

-- 8. MÃ GIẢM GIÁ (Vouchers)
SET IDENTITY_INSERT MaGiamGia ON;
INSERT INTO MaGiamGia (MaGiamGia, Code, MoTa, PhanTramGiam, SoTienGiamToiDa, DonHangToiThieu, SoLuong, DaDung, NgayBatDau, NgayKetThuc, TrangThai) VALUES
(1, 'CHAOBAN', N'Giảm 10% cho khách hàng mới đặt hoa lần đầu', 10, 100000, 300000, 200, 18, '2026-01-01', '2026-12-31', 1),
(2, 'TRIAN', N'Giảm 15% tối đa 200.000đ mừng kỷ niệm HAUTE Flowers', 15, 200000, 500000, 150, 42, '2026-01-01', '2026-12-31', 1),
(3, 'MUAXUAN', N'Giảm trực tiếp 50.000đ cho đơn hoa mùa yêu thương', 10, 50000, 400000, 300, 65, '2026-01-01', '2026-12-31', 1),
(4, 'LUXURY', N'Giảm 20% tối đa 500.000đ cho bộ sưu tập hoa cao cấp', 20, 500000, 1500000, 100, 12, '2026-01-01', '2026-12-31', 1),
(5, 'FREESHIP', N'Hỗ trợ 30.000đ phí giao hoa nội ô Cao Lãnh', 5, 30000, 350000, 500, 108, '2026-01-01', '2026-12-31', 1);
SET IDENTITY_INSERT MaGiamGia OFF;
GO

-- 9. ĐƠN HÀNG MẪU VÀ CHI TIẾT ĐƠN HÀNG
SET IDENTITY_INSERT DonHang ON;
INSERT INTO DonHang (MaDonHang, MaDonHangCode, MaNguoiDung, MaGiamGia, HoTenNguoiNhan, SoDienThoaiNguoiNhan, DiaChiGiaoHang, NgayGiaoHang, GioGiaoHang, LoiNhanThiep, PhuongThucThanhToan, TrangThaiThanhToan, PhiGiaoHang, TongTienHang, SoTienGiam, TongThanhToan, TrangThaiDonHang, GhiChu, NgayTao) VALUES
(1, 'HT-20261115-001', 2, 1, N'Lê Thảo My', '0901234567', N'Số 88 đường Nguyễn Huệ, Phường 1, TP. Cao Lãnh, Đồng Tháp', CAST(DATEADD(DAY, -2, GETDATE()) AS DATE), N'Sáng (08:00 - 11:00)', N'Chúc mừng sinh nhật bạn thân thương! Mong bạn luôn xinh đẹp như những đóa hồng ngát hương này.', N'COD', N'DaThanhToan', 0, 899000, 89900, 809100, N'HOAN_TAT', N'Đã giao đúng giờ', DATEADD(DAY, -2, GETDATE())),
(2, 'HT-20261116-002', 3, 2, N'Nguyễn Thị Mai', '0987654321', N'Số 12 đường Hùng Vương, Phường 2, TP. Cao Lãnh, Đồng Tháp', CAST(GETDATE() AS DATE), N'Chiều (14:00 - 17:00)', N'Kính tặng Mẹ yêu! Con chúc Mẹ luôn bình an và vui khỏe mỗi ngày bên gia đình.', N'ChuyenKhoanQR', N'DaThanhToan', 20000, 1009000, 151350, 877650, N'HOAN_TAT', N'Khách đã quét VietQR thành công', GETDATE()),
(3, 'HT-20261117-003', 2, NULL, N'Lê Thảo My', '0901234567', N'Số 88 đường Nguyễn Huệ, Phường 1, TP. Cao Lãnh, Đồng Tháp', CAST(DATEADD(DAY, -1, GETDATE()) AS DATE), N'Sáng (08:00 - 11:00)', N'Gửi em, vạt nắng ban mai ngọt lành nhất đời anh.', N'ChuyenKhoanQR', N'DaThanhToan', 0, 1009000, 0, 1009000, N'DANG_GIAO', N'Shipper đang trên đường giao hoa', DATEADD(DAY, -1, GETDATE())),
(4, 'HT-20261118-004', 3, 3, N'Trần Minh Khoa', '0918765432', N'Tòa nhà Viettel Cao Lãnh, Phường Mỹ Phú, TP. Cao Lãnh', CAST(GETDATE() AS DATE), N'Chiều (14:00 - 17:00)', N'Chúc mừng khai trương đại hồng phát! Chúc anh chị buôn may bán đắt.', N'COD', N'ChuaThanhToan', 20000, 1009000, 50000, 979000, N'DANG_CAM_HOA', N'Florist đang chọn hoa tươi để cắm', GETDATE()),
(5, 'HT-20261118-005', 2, NULL, N'Phan Hoàng Yến', '0933112233', N'Khu dân cư Phường 4, TP. Cao Lãnh, Đồng Tháp', CAST(GETDATE() AS DATE), N'Tối (17:00 - 20:00)', N'Mừng ngày kỷ niệm tình yêu của chúng ta!', N'ChuyenKhoanQR', N'ChuaThanhToan', 20000, 1390000, 0, 1410000, N'CHO_XAC_NHAN', N'Khách mới đặt qua web', GETDATE());
SET IDENTITY_INSERT DonHang OFF;
GO

INSERT INTO ChiTietDonHang (MaDonHang, MaBoHoa, TenBoHoa, DonGia, SoLuong, ThanhTien, LoiNhanThiep) VALUES
(1, 1, N'Rose Bouquet - Nàng Thơ O''Hara', 899000, 1, 899000, N'Chúc mừng sinh nhật bạn thân thương!'),
(2, 2, N'Dream Symphony - Giao Hưởng Mộng Mơ', 1009000, 1, 1009000, N'Kính tặng Mẹ yêu!'),
(3, 3, N'Soleil Voreu - Vạt Nắng Mặt Trời', 1009000, 1, 1009000, N'Gửi em, vạt nắng ban mai ngọt lành.'),
(4, 4, N'Jardin Trianon - Vườn Hoa Hoàng Gia', 1009000, 1, 1009000, N'Chúc mừng khai trương đại hồng phát!'),
(5, 5, N'Dạ Khúc Tình Yêu - Serenade of Love', 1390000, 1, 1390000, N'Mừng ngày kỷ niệm tình yêu của chúng ta!');
GO

-- 10. ĐÁNH GIÁ HOA (Reviews từ khách đã mua)
INSERT INTO DanhGia (MaNguoiDung, MaBoHoa, MaDonHang, SoSao, NoiDung, NgayDanhGia, TrangThaiDuyet) VALUES
(2, 1, 1, 5, N'Hoa thực sự đẹp ngoài sức mong đợi! Từng bông hồng O''Hara nở to, cánh dày và thơm ngát khắp phòng. Thiệp viết tay nét chữ rất nắn nót. Mình sẽ ủng hộ HAUTE Flowers dài dài!', '2026-11-15 14:00:00', 1),
(3, 2, 2, 5, N'Mẹ mình nhận hoa khen nức nở. Hoa phối màu pastel rất sang trọng, cắm tỉ mỉ và giao đúng giờ hẹn tại Cao Lãnh. Cảm ơn shop rất nhiều!', '2026-11-16 18:30:00', 1);
GO

-- 11. BÀI VIẾT MẸO CHĂM SÓC HOA TƯƠI (8 bài viết cẩm nang)
SET IDENTITY_INSERT BaiViet_MeoChamSoc ON;
INSERT INTO BaiViet_MeoChamSoc (MaBaiViet, TieuDe, Slug, MaLoaiHoa, TomTat, NoiDung, HinhAnh, LuotXem) VALUES
(1, N'3 Bước Cơ Bản Để Bình Hoa Cắm Tươi Lâu Suốt 7 Ngày', '3-buoc-co-ban-cham-hoa-tuoi-7-ngay', NULL, 
 N'Bí quyết vàng từ nghệ nhân hoa HAUTE: Cắt vát 45 độ, giữ nơi thoáng mát và bổ sung nước sạch mỗi ngày.', 
 N'Hoa tươi mang lại nguồn sinh khí diệu kỳ cho không gian sống. Tuy nhiên, nếu không biết chăm sóc đúng cách, hoa rất nhanh tàn úng. Sau đây là 3 nguyên tắc căn bản nhất: 1. Cắt vát gốc 45 độ: Luôn dùng dao hoặc kéo thật sắc cắt chéo cuống hoa ngập trong nước để không làm bọt khí lọt vào mao mạch hút nước. 2. Chọn không gian thoáng mát: Tuyệt đối tránh để bình hoa trực tiếp dưới ánh nắng gay gắt, gần quạt gió công suất lớn hoặc gần trái cây chín (khí ethylene từ trái cây sẽ làm hoa nhanh già). 3. Thay nước mỗi ngày: Vi khuẩn sinh sôi trong nước là nguyên nhân chính gây thối cuống hoa. Hãy súc bình thật sạch và bổ sung nước mới mỗi sáng.', 
 '/Content/images/hoa2.jpg', 1420),

(2, N'Cách Dưỡng Hoa Hồng O''Hara Nở Căng Tròn Và Thơm Ngát', 'cach-duong-hoa-hong-ohara', 1, 
 N'Hoa hồng O''Hara kiêu kỳ kiểu Pháp cần mực nước cắm vừa phải và kỹ thuật cắt tỉa gai lá chuẩn mực.', 
 N'Hồng Pink O''Hara là loài hoa chủ đạo tại HAUTE Flowers. Để đóa hoa nở tròn đầy như đài sen, bạn cần tỉa bỏ hết các lá phía dưới mực nước cắm. Không vặt bỏ những cánh hoa màu ngà ngoài cùng vì đó là cánh bảo vệ form hoa tự nhiên. Nên dùng nước ấm khoảng 30 độ C để kích thích búp hoa hé nở nhẹ nhàng.', 
 '/Content/images/rose.jpg', 980),

(3, N'Bí Quyết Hồi Sinh Hoa Cẩm Tú Cầu Bị Héo Rũ Nhanh Chóng', 'bi-quyet-hoi-sinh-cam-tu-cau', 6, 
 N'Cẩm tú cầu là loài hoa đặc biệt hút nước qua cánh, chỉ cần ngâm cả đóa hoa vào chậu nước mát 30 phút.', 
 N'Nếu lỡ quên thay nước khiến cẩm tú cầu bị gục đầu héo rũ, đừng vội vứt đi! Hãy cắt lại gốc một đoạn 2cm rồi ngâm ngập toàn bộ đóa hoa vào một chậu nước mát sạch trong 30-45 phút. Cánh hoa sẽ hút nước no nê và căng tràn sức sống trở lại như vừa mới hái.', 
 '/Content/images/hoa2.jpg', 870),

(4, N'Mẹo Giữ Hoa Tulip Hà Lan Thẳng Cành Không Bị Cong Rũ', 'meo-giu-hoa-tulip-thang-canh', 5, 
 N'Tulip tiếp tục dài ra sau khi cắm và rất thích nước lạnh. Bí quyết là thả vài viên đá lạnh vào bình mỗi sáng.', 
 N'Tulip là loài hoa hướng sáng mãnh liệt và thân cây có tính chất tiếp tục tăng trưởng trong bình cắm. Để cành hoa đứng thẳng kiêu hãnh, hãy cắm trong bình thủy tinh cao cổ, mực nước chỉ cần ngập khoảng 8-10cm và mỗi ngày thả vào bình 2-3 viên đá lạnh.', 
 '/Content/images/hoa2.jpg', 640),

(5, N'Xử Lý Hoa Mẫu Đơn Peony Bung Nở Đúng Ngày Tiệc', 'xu-ly-hoa-mau-don-peony-bung-no', 4, 
 N'Cách rửa sạch lớp nhựa ngọt bọc ngoài búp mẫu đơn để từng lớp cánh lụa bung nở rực rỡ nhất.', 
 N'Khi mua mẫu đơn ở dạng búp tròn, trên bề mặt búp thường có một lớp sáp nhựa ngọt tự nhiên do hoa tiết ra để bảo vệ. Lớp nhựa này vô tình khiến cánh hoa dính chặt khó nở. Hãy dùng khăn ẩm ấm lau nhẹ nhàng quanh búp hoa hoặc xả nhẹ dưới vòi nước ấm, hoa sẽ nở bừng sau 4-6 giờ.', 
 '/Content/images/hoa3.jpg', 750),

(6, N'Tự Pha Nước Dưỡng Hoa Tươi Tại Nhà Bằng Chanh Và Đường', 'tu-pha-nuoc-duong-hoa-tai-nha', NULL, 
 N'Công thức tự nhiên thay thế gói hóa chất: Đường cung cấp dinh dưỡng, nước cốt chanh tiêu diệt vi khuẩn.', 
 N'Bạn không có sẵn gói thuốc dưỡng hoa? Hãy pha theo tỷ lệ: 1 lít nước sạch + 1 muỗng cà phê đường cát trắng (nuôi dưỡng tế bào hoa) + 2 muỗng cà phê nước cốt chanh tươi (axit citric làm giảm độ pH của nước, ngăn chặn vi khuẩn sinh sôi). Nước cắm hoa sẽ trong vắt và hoa tươi bền hơn 5 ngày.', 
 '/Content/images/cut.png', 1120),

(7, N'Vị Trí Đặt Bình Hoa Trong Nhà Đón Tài Lộc Và Phong Thủy', 'vi-tri-dat-binh-hoa-trong-nha', NULL, 
 N'Hướng dẫn bài trí hoa tươi tại phòng khách, bàn làm việc để thu hút vượng khí và năng lượng an lành.', 
 N'Theo phong thủy, hoa tươi đại diện cho hành Mộc tràn đầy sinh khí. Đặt bình hoa tông vàng hoặc đỏ ở hướng Đông Nam (cung Tài Lộc) giúp gia chủ thu hút may mắn và tài vận. Đặt hoa pastel tại bàn làm việc giúp xoa dịu áp lực công việc và kích hoạt cảm hứng sáng tạo.', 
 '/Content/images/banner.png', 820),

(8, N'Cách Phơi Hoa Khô Nghệ Thuật Lưu Giữ Kỷ Niệm Yêu Thương', 'cach-phoi-hoa-kho-nghe-thuat', NULL, 
 N'Phương pháp treo ngược hoa nơi khô ráo để giữ màu sắc vintage lãng mạn qua nhiều năm tháng.', 
 N'Bó hoa người thương tặng trong ngày đặc biệt có thể lưu giữ vĩnh viễn. Khi hoa bắt đầu chớm tàn ở cuống nhưng cánh còn nguyên form, hãy bó chặt lại bằng dây thừng nhỏ và treo ngược cuống hoa ở nơi khô thoáng, tránh ánh sáng mặt trời trong 2-3 tuần. Bạn sẽ có một bó hoa khô vintage tuyệt đẹp để trang trí góc học tập.', 
 '/Content/images/tem.png', 910);
SET IDENTITY_INSERT BaiViet_MeoChamSoc OFF;
GO

-- 12. BÀI VIẾT GÓC TRÒ CHUYỆN (Garden Talk)
SET IDENTITY_INSERT BaiDang_GocTroChuyen ON;
INSERT INTO BaiDang_GocTroChuyen (MaBaiDang, MaNguoiDung, TieuDe, NoiDung, HinhAnh, SoLuotThich, TrangThaiDuyet) VALUES
(1, 2, N'Bó hoa đầu tiên tôi tự thưởng cho bản thân sau ngày bảo vệ luận văn', 
 N'Hôm nay nhận kết quả bảo vệ đồ án tốt nghiệp loại Giỏi, bước chân ra khỏi giảng đường, điều đầu tiên mình làm là ghé atelier HAUTE Flowers tự tay chọn một bó Rose Bouquet thơm ngát. Phụ nữ chúng mình, đôi khi không cần chờ đợi ai tặng, tự yêu thương và chúc mừng chính mình là điều tuyệt vời nhất!', 
 '/Content/images/rose.jpg', 24, 1),
(2, 3, N'Kỷ niệm ngày cưới thứ 5 tại Cao Lãnh: Bất ngờ dành cho bà xã', 
 N'Đặt bó Soleil Voreu giao đến cơ quan của vợ, lúc đầu sợ hoa dập nát khi đi đường nhưng shop bọc hoa cực kỳ chu đáo. Vợ gọi điện về giọng rưng rưng vì hạnh phúc. Cảm ơn HAUTE Flowers đã giúp người đàn ông khô khan như mình gửi trọn yêu thương.', 
 '/Content/images/hoa4.jpg', 18, 1),
(3, 2, N'Góc ban công nhỏ xanh mát với những bông cúc Tana bình dị', 
 N'Cuối tuần, pha một tách trà sen Đồng Tháp, ngồi ngắm bình cúc Tana cắm mộc mạc bên khung cửa sổ. Bao nhiêu mệt mỏi của tuần làm việc trôi đi hết. Hoa tươi quả thật là liều thuốc chữa lành tâm hồn dịu dàng nhất.', 
 '/Content/images/hoa3.jpg', 32, 1);
SET IDENTITY_INSERT BaiDang_GocTroChuyen OFF;
GO

-- BÌNH LUẬN GÓC TRÒ CHUYỆN
INSERT INTO BinhLuan (MaBaiDang, MaNguoiDung, NoiDung) VALUES
(1, 3, N'Chúc mừng bạn Thảo My nhé! Tự thưởng cho bản thân là điều vô cùng xứng đáng.'),
(1, 1, N'HAUTE Flowers rất vinh dự được đồng hành cùng khoảnh khắc rạng rỡ của bạn! Chúc bạn gặt hái nhiều thành công mới.'),
(2, 2, N'Anh chồng của năm đây rồi! Chúc hai anh chị mãi mãi hạnh phúc như ngày đầu nhé.');
GO

-- 13. TIN NHẮN HỖ TRỢ KHÁCH HÀNG
INSERT INTO TinNhanHoTro (MaNguoiDung, HoTenKhach, SdtKhach, NoiDung, PhiaShopTraLoi, DaXem) VALUES
(2, N'Lê Thảo My', '0901234567', N'Shop ơi, bó Rose Bouquet mình muốn đổi giấy bọc sang màu kem sáng được không?', N'Dạ hoàn toàn được bạn nhé! Nghệ nhân HAUTE sẽ đổi giấy bọc kem satin cao cấp cho bạn nha.', 1),
(NULL, N'Võ Hoàng Quân', '0988776655', N'Mình muốn đặt hoa giao gấp trong 2 tiếng tại Phường 3 Cao Lãnh có kịp không shop?', N'Dạ kịp bạn nhé! Shop có dịch vụ hỏa tốc 2 giờ nội ô Cao Lãnh, bạn chọn mẫu hoa và để lại địa chỉ cụ thể nhé ạ.', 1);
GO

-- 14. BANNERS TRANG CHỦ
SET IDENTITY_INSERT Banner ON;
INSERT INTO Banner (MaBanner, TieuDe, PhuDe, HinhAnh, LienKet, ThuTu, TrangThai) VALUES
(1, N'HAUTE FLOWERS', N'Những đóa hoa kể câu chuyện yêu thương dịu dàng nơi xứ sen Cao Lãnh', '/Content/images/banner.png', '/Flowers.aspx', 1, 1),
(2, N'HAUTE SIGNATURE COLLECTION', N'Tuyển chọn những đóa hoa ngoại nhập quý hiếm và thiết kế độc bản', '/Content/images/banner2.png', '/Flowers.aspx', 2, 1);
SET IDENTITY_INSERT Banner OFF;
GO

-- ============================================================================
-- ĐỒNG BỘ SỐ LƯỢNG ĐÃ BÁN THỰC TẾ GIỮA TRANG SẢN PHẨM VÀ DASHBOARD
-- ============================================================================
UPDATE b
SET b.SoLuotBan = ISNULL((
    SELECT SUM(ct.SoLuong)
    FROM ChiTietDonHang ct
    INNER JOIN DonHang dh ON ct.MaDonHang = dh.MaDonHang
    WHERE ct.MaBoHoa = b.MaBoHoa AND dh.TrangThaiDonHang <> N'DA_HUY'
), 0)
FROM BoHoa b;
GO
