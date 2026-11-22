using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Data
{
    public class NguoiDungDAL
    {
        public NguoiDung Login(string soDienThoai, string matKhau)
        {
            string sql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                WHERE nd.SoDienThoai = @SoDienThoai AND nd.TrangThai = N'HoatDong'";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@SoDienThoai", soDienThoai.Trim()));
            if (dt.Rows.Count == 0) return null;

            DataRow r = dt.Rows[0];
            string salt = r["Salt"].ToString();
            string storedHash = r["MatKhauHash"].ToString();

            if (DatabaseHelper.VerifyPassword(matKhau, salt, storedHash))
            {
                return MapRowToUser(r);
            }
            return null;
        }

        public NguoiDung LoginOrRegisterGoogle(string googleId, string email, string hoTen, string avatar)
        {
            string findSql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                WHERE nd.GoogleId = @GoogleId OR (nd.Email = @Email AND nd.Email IS NOT NULL)";

            DataTable dt = DatabaseHelper.ExecuteQuery(findSql,
                new SqlParameter("@GoogleId", googleId),
                new SqlParameter("@Email", email ?? ""));

            if (dt.Rows.Count > 0)
            {
                var user = MapRowToUser(dt.Rows[0]);
                if (string.IsNullOrEmpty(user.GoogleId))
                {
                    DatabaseHelper.ExecuteNonQuery("UPDATE NguoiDung SET GoogleId = @GoogleId WHERE MaNguoiDung = @Id",
                        new SqlParameter("@GoogleId", googleId),
                        new SqlParameter("@Id", user.MaNguoiDung));
                }
                return user;
            }

            string salt = DatabaseHelper.GenerateSalt();
            string dummyHash = DatabaseHelper.HashPassword(Guid.NewGuid().ToString(), salt);
            string autoPhone = "GG_" + (googleId.Length > 10 ? googleId.Substring(0, 10) : googleId);

            string insertSql = @"
                INSERT INTO NguoiDung (HoTen, SoDienThoai, MatKhauHash, Salt, Email, GoogleId, AnhDaiDien, MaVaiTro, TrangThai)
                VALUES (@HoTen, @Phone, @Hash, @Salt, @Email, @GoogleId, @Avatar, 3, N'HoatDong');
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(insertSql,
                new SqlParameter("@HoTen", hoTen ?? "Khách hàng Google"),
                new SqlParameter("@Phone", autoPhone),
                new SqlParameter("@Hash", dummyHash),
                new SqlParameter("@Salt", salt),
                new SqlParameter("@Email", (object)email ?? DBNull.Value),
                new SqlParameter("@GoogleId", googleId),
                new SqlParameter("@Avatar", (object)avatar ?? "/Content/images/user-default.png")
            );

            return GetById(Convert.ToInt32(newId));
        }

        public int Register(NguoiDung u, string rawPassword)
        {
            string checkSql = "SELECT COUNT(*) FROM NguoiDung WHERE SoDienThoai = @Phone";
            int exists = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql, new SqlParameter("@Phone", u.SoDienThoai.Trim())));
            if (exists > 0) return -1;

            string salt = DatabaseHelper.GenerateSalt();
            string hash = DatabaseHelper.HashPassword(rawPassword, salt);

            int roleId = u.MaVaiTro > 0 ? u.MaVaiTro : 3;

            string sql = @"
                INSERT INTO NguoiDung (HoTen, SoDienThoai, MatKhauHash, Salt, Email, DiaChi, DiemTichLuy, MaVaiTro, TrangThai)
                VALUES (@HoTen, @Phone, @Hash, @Salt, @Email, @DiaChi, @Diem, @Role, N'HoatDong');
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(sql,
                new SqlParameter("@HoTen", u.HoTen),
                new SqlParameter("@Phone", u.SoDienThoai.Trim()),
                new SqlParameter("@Hash", hash),
                new SqlParameter("@Salt", salt),
                new SqlParameter("@Email", (object)u.Email ?? DBNull.Value),
                new SqlParameter("@DiaChi", (object)u.DiaChi ?? DBNull.Value),
                new SqlParameter("@Diem", u.DiemTichLuy),
                new SqlParameter("@Role", roleId)
            );

            return Convert.ToInt32(newId);
        }

        public NguoiDung GetById(int id)
        {
            string sql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                WHERE nd.MaNguoiDung = @Id";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Id", id));
            if (dt.Rows.Count == 0) return null;
            return MapRowToUser(dt.Rows[0]);
        }

        public bool UpdateProfile(NguoiDung u)
        {
            string sql = @"
                UPDATE NguoiDung SET
                    HoTen = @HoTen,
                    Email = @Email,
                    DiaChi = @DiaChi
                WHERE MaNguoiDung = @Id";

            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", u.MaNguoiDung),
                new SqlParameter("@HoTen", u.HoTen),
                new SqlParameter("@Email", (object)u.Email ?? DBNull.Value),
                new SqlParameter("@DiaChi", (object)u.DiaChi ?? DBNull.Value)
            ) > 0;
        }

        public bool AdminUpdateUser(NguoiDung u, string newPassword)
        {
            string sql = @"
                UPDATE NguoiDung SET
                    HoTen = @HoTen,
                    Email = @Email,
                    DiaChi = @DiaChi,
                    MaVaiTro = @MaVaiTro,
                    DiemTichLuy = @DiemTichLuy,
                    TrangThai = @TrangThai
                WHERE MaNguoiDung = @Id";

            bool updated = DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", u.MaNguoiDung),
                new SqlParameter("@HoTen", u.HoTen),
                new SqlParameter("@Email", (object)u.Email ?? DBNull.Value),
                new SqlParameter("@DiaChi", (object)u.DiaChi ?? DBNull.Value),
                new SqlParameter("@MaVaiTro", u.MaVaiTro),
                new SqlParameter("@DiemTichLuy", u.DiemTichLuy),
                new SqlParameter("@TrangThai", u.TrangThai)
            ) > 0;

            if (updated && !string.IsNullOrEmpty(newPassword))
            {
                string newSalt = DatabaseHelper.GenerateSalt();
                string newHash = DatabaseHelper.HashPassword(newPassword, newSalt);
                DatabaseHelper.ExecuteNonQuery("UPDATE NguoiDung SET MatKhauHash = @Hash, Salt = @Salt WHERE MaNguoiDung = @Id",
                    new SqlParameter("@Hash", newHash),
                    new SqlParameter("@Salt", newSalt),
                    new SqlParameter("@Id", u.MaNguoiDung));
            }

            return updated;
        }

        public bool Delete(int userId)
        {
            string sql = "DELETE FROM NguoiDung WHERE MaNguoiDung = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", userId)) > 0;
        }

        public DataTable GetAllRoles()
        {
            return DatabaseHelper.ExecuteQuery("SELECT MaVaiTro, TenVaiTro FROM VaiTro ORDER BY MaVaiTro ASC");
        }

        public bool ChangePassword(int userId, string oldPass, string newPass)
        {
            var u = GetById(userId);
            if (u == null) return false;

            if (!DatabaseHelper.VerifyPassword(oldPass, u.Salt, u.MatKhauHash))
                return false;

            string newSalt = DatabaseHelper.GenerateSalt();
            string newHash = DatabaseHelper.HashPassword(newPass, newSalt);

            string sql = "UPDATE NguoiDung SET MatKhauHash = @Hash, Salt = @Salt WHERE MaNguoiDung = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Hash", newHash),
                new SqlParameter("@Salt", newSalt),
                new SqlParameter("@Id", userId)
            ) > 0;
        }

        public List<NguoiDung> GetAllUsers()
        {
            var list = new List<NguoiDung>();
            string sql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                ORDER BY nd.NgayTao DESC";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql);
            foreach (DataRow r in dt.Rows)
            {
                list.Add(MapRowToUser(r));
            }
            return list;
        }

        public bool ToggleStatus(int userId, string status)
        {
            string sql = "UPDATE NguoiDung SET TrangThai = @Status WHERE MaNguoiDung = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Status", status),
                new SqlParameter("@Id", userId)) > 0;
        }

        private NguoiDung MapRowToUser(DataRow r)
        {
            return new NguoiDung
            {
                MaNguoiDung = Convert.ToInt32(r["MaNguoiDung"]),
                HoTen = r["HoTen"].ToString(),
                SoDienThoai = r["SoDienThoai"].ToString(),
                MatKhauHash = r["MatKhauHash"].ToString(),
                Salt = r["Salt"].ToString(),
                Email = r["Email"] != DBNull.Value ? r["Email"].ToString() : "",
                GoogleId = r["GoogleId"] != DBNull.Value ? r["GoogleId"].ToString() : "",
                AnhDaiDien = r["AnhDaiDien"] != DBNull.Value ? r["AnhDaiDien"].ToString() : "/Content/images/user-default.png",
                DiaChi = r["DiaChi"] != DBNull.Value ? r["DiaChi"].ToString() : "",
                DiemTichLuy = Convert.ToInt32(r["DiemTichLuy"]),
                MaVaiTro = Convert.ToInt32(r["MaVaiTro"]),
                TenVaiTro = r["TenVaiTro"].ToString(),
                TrangThai = r["TrangThai"].ToString(),
                NgayTao = Convert.ToDateTime(r["NgayTao"])
            };
        }
    }
}