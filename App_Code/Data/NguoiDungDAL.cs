using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using HuynhTramFlowers.Models;
using System.Configuration;
using System.Net;
using System.Net.Mail;

namespace HuynhTramFlowers.Data
{
    public class NguoiDungDAL
    {
        // kiểm tra đăng nhập người dùng
        public NguoiDung Login(string loginInput, string matKhau)
        {
            bool isLocked;
            return Login(loginInput, matKhau, out isLocked);
        }

        public NguoiDung Login(string loginInput, string matKhau, out bool isLocked)
        {
            isLocked = false;
            string sql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                WHERE (nd.SoDienThoai = @Input OR nd.Email = @Input)";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Input", loginInput.Trim()));
            foreach (DataRow r in dt.Rows)
            {
                string salt = r["Salt"].ToString();
                string storedHash = r["MatKhauHash"].ToString();

                if (DatabaseHelper.VerifyPassword(matKhau, salt, storedHash))
                {
                    string trangThai = r["TrangThai"] != DBNull.Value ? r["TrangThai"].ToString().Trim() : "";
                    if (!string.Equals(trangThai, "HoatDong", StringComparison.OrdinalIgnoreCase))
                    {
                        isLocked = true;
                        return null;
                    }
                    return MapRowToUser(r);
                }
            }
            return null;
        }

        // đăng nhập hoặc đăng ký bằng google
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
                if (!string.Equals(user.TrangThai, "HoatDong", StringComparison.OrdinalIgnoreCase))
                {
                    return user;
                }
                if (string.IsNullOrEmpty(user.GoogleId))
                {
                    DatabaseHelper.ExecuteNonQuery("UPDATE NguoiDung SET GoogleId = @GoogleId WHERE MaNguoiDung = @Id",
                        new SqlParameter("@GoogleId", googleId),
                        new SqlParameter("@Id", user.MaNguoiDung));
                }
                return user;
            }

            string salt = DatabaseHelper.GenerateSalt();
            string defaultHash = DatabaseHelper.HashPassword("Khach@123", salt);

            string insertSql = @"
                INSERT INTO NguoiDung (HoTen, SoDienThoai, MatKhauHash, Salt, Email, GoogleId, AnhDaiDien, MaVaiTro, TrangThai, NgayTao)
                VALUES (@HoTen, NULL, @Hash, @Salt, @Email, @GoogleId, @Avatar, 3, N'HoatDong', DATEADD(HOUR, 7, GETUTCDATE()));
                SELECT SCOPE_IDENTITY();";

            object newId = DatabaseHelper.ExecuteScalar(insertSql,
                new SqlParameter("@HoTen", hoTen ?? "Khách hàng Google"),
                new SqlParameter("@Hash", defaultHash),
                new SqlParameter("@Salt", salt),
                new SqlParameter("@Email", (object)email ?? DBNull.Value),
                new SqlParameter("@GoogleId", googleId),
                new SqlParameter("@Avatar", (object)avatar ?? "/Content/images/user-default.png")
            );

            return GetById(Convert.ToInt32(newId));
        }

        // đăng ký tài khoản người dùng mới
        public int Register(NguoiDung u, string rawPassword)
        {
            string checkSql = "SELECT COUNT(*) FROM NguoiDung WHERE SoDienThoai = @Phone";
            int exists = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql, new SqlParameter("@Phone", u.SoDienThoai.Trim())));
            if (exists > 0) return -1;

            string salt = DatabaseHelper.GenerateSalt();
            string hash = DatabaseHelper.HashPassword(rawPassword, salt);

            int roleId = u.MaVaiTro > 0 ? u.MaVaiTro : 3;

            string sql = @"
                INSERT INTO NguoiDung (HoTen, SoDienThoai, MatKhauHash, Salt, Email, DiaChi, DiemTichLuy, MaVaiTro, TrangThai, NgayTao)
                VALUES (@HoTen, @Phone, @Hash, @Salt, @Email, @DiaChi, @Diem, @Role, N'HoatDong', DATEADD(HOUR, 7, GETUTCDATE()));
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

        // lấy người dùng theo mã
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

        // lấy người dùng theo email
        public NguoiDung GetByEmail(string email)
        {
            string sql = @"
                SELECT nd.*, vt.TenVaiTro 
                FROM NguoiDung nd
                INNER JOIN VaiTro vt ON nd.MaVaiTro = vt.MaVaiTro
                WHERE nd.Email = @Email AND nd.TrangThai = N'HoatDong'";

            DataTable dt = DatabaseHelper.ExecuteQuery(sql, new SqlParameter("@Email", email.Trim()));
            if (dt.Rows.Count == 0) return null;
            return MapRowToUser(dt.Rows[0]);
        }

        // kiểm tra email đã tồn tại
        public bool IsEmailExists(string email)
        {
            string sql = "SELECT COUNT(*) FROM NguoiDung WHERE Email = @Email";
            int count = Convert.ToInt32(DatabaseHelper.ExecuteScalar(sql, new SqlParameter("@Email", email.Trim())));
            return count > 0;
        }

        // đặt lại mật khẩu theo email
        public bool ResetPasswordByEmail(string email, string newPassword)
        {
            string newSalt = DatabaseHelper.GenerateSalt();
            string newHash = DatabaseHelper.HashPassword(newPassword, newSalt);

            string sql = "UPDATE NguoiDung SET MatKhauHash = @Hash, Salt = @Salt WHERE Email = @Email";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Hash", newHash),
                new SqlParameter("@Salt", newSalt),
                new SqlParameter("@Email", email.Trim())
            ) > 0;
        }

        // gửi mã otp qua email
        public static void SendOtpEmail(string toEmail, string otpCode, string purposeTitle)
        {
            string fromEmail = ConfigurationManager.AppSettings["SmtpEmail"];
            string appPassword = ConfigurationManager.AppSettings["SmtpAppPassword"];

            if (string.IsNullOrWhiteSpace(fromEmail) || string.IsNullOrWhiteSpace(appPassword))
            {
                throw new Exception("Chưa cấu hình SmtpEmail hoặc SmtpAppPassword trong Web.config.");
            }

            string body = string.Format(@"
            <div style='font-family: Georgia, serif; max-width: 520px; margin: 0 auto; background: #FFFDF9; border: 1px solid #D8C092; border-radius: 18px; padding: 32px; color: #2A1B14;'>
                <div style='text-align: center; border-bottom: 1px solid #EADBC8; padding-bottom: 18px; margin-bottom: 22px;'>
                    <div style='font-size: 11px; letter-spacing: 3px; color: #9C7228; font-weight: bold;'>HAUTE ATELIER</div>
                    <h2 style='margin: 6px 0 0; color: #7A3B3B; font-size: 22px;'>{0}</h2>
                </div>
                <p style='font-family: Arial, sans-serif; font-size: 14px; line-height: 1.6; color: #4A3B35;'>
                    Xin chào quý khách,<br/>
                    Mã xác thực OTP gồm 6 chữ số của bạn tại <strong>HAUTE Flowers</strong> là:
                </p>
                <div style='text-align: center; margin: 24px 0; padding: 8px 0; background: transparent;'>
                    <span style='font-family: Arial, sans-serif; font-size: 32px; font-weight: bold; letter-spacing: 8px; color: #872F35;'>{1}</span>
                </div>
                <p style='font-family: Arial, sans-serif; font-size: 12.5px; color: #7A6A63; line-height: 1.5;'>
                    Mã có hiệu lực trong vòng <strong>5 phút</strong>. Tuyệt đối không chia sẻ mã này cho bất kỳ ai để bảo vệ tài khoản của bạn.
                </p>
            </div>", purposeTitle, otpCode);

            using (var msg = new MailMessage())
            {
                msg.From = new MailAddress(fromEmail, "HAUTE Flowers");
                msg.To.Add(toEmail.Trim());
                msg.Subject = "[HAUTE Flowers] Mã OTP xác thực: " + otpCode;
                msg.Body = body;
                msg.IsBodyHtml = true;

                using (var smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.EnableSsl = true;
                    smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                    smtp.UseDefaultCredentials = false;
                    smtp.Credentials = new NetworkCredential(fromEmail, appPassword.Replace(" ", ""));
                    smtp.Send(msg);
                }
            }
        }

        // cập nhật hồ sơ người dùng
        public bool UpdateProfile(NguoiDung u)
        {
            string cleanPhone = (u.SoDienThoai ?? "").Trim();

            if (!string.IsNullOrEmpty(cleanPhone))
            {
                string checkSql = "SELECT COUNT(*) FROM NguoiDung WHERE SoDienThoai = @Phone AND MaNguoiDung <> @Id";
                int exists = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql,
                    new SqlParameter("@Phone", cleanPhone),
                    new SqlParameter("@Id", u.MaNguoiDung)));

                if (exists > 0)
                {
                    throw new Exception("Số điện thoại này đã được sử dụng cho tài khoản khác!");
                }
            }

            string sql = @"
                UPDATE NguoiDung SET
                    HoTen = @HoTen,
                    SoDienThoai = @Phone,
                    Email = @Email,
                    DiaChi = @DiaChi
                WHERE MaNguoiDung = @Id";

            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", u.MaNguoiDung),
                new SqlParameter("@HoTen", u.HoTen),
                new SqlParameter("@Phone", string.IsNullOrEmpty(cleanPhone) ? (object)DBNull.Value : cleanPhone),
                new SqlParameter("@Email", string.IsNullOrWhiteSpace(u.Email) ? (object)DBNull.Value : u.Email.Trim()),
                new SqlParameter("@DiaChi", string.IsNullOrWhiteSpace(u.DiaChi) ? (object)DBNull.Value : u.DiaChi.Trim())
            ) > 0;
        }

        // cập nhật tài khoản từ quản trị
        public bool AdminUpdateUser(NguoiDung u, string newPassword)
        {
            string checkSql = "SELECT COUNT(*) FROM NguoiDung WHERE SoDienThoai = @Phone AND MaNguoiDung <> @Id";
            int exists = Convert.ToInt32(DatabaseHelper.ExecuteScalar(checkSql,
                new SqlParameter("@Phone", u.SoDienThoai.Trim()),
                new SqlParameter("@Id", u.MaNguoiDung)));

            if (exists > 0) return false;

            string sql = @"
                UPDATE NguoiDung SET
                    HoTen = @HoTen,
                    SoDienThoai = @Phone,
                    Email = @Email,
                    DiaChi = @DiaChi,
                    MaVaiTro = @MaVaiTro,
                    DiemTichLuy = @DiemTichLuy,
                    TrangThai = @TrangThai
                WHERE MaNguoiDung = @Id";

            bool updated = DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Id", u.MaNguoiDung),
                new SqlParameter("@HoTen", u.HoTen),
                new SqlParameter("@Phone", u.SoDienThoai.Trim()),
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

        // xóa tài khoản người dùng
        public bool Delete(int userId)
        {
            string sql = "DELETE FROM NguoiDung WHERE MaNguoiDung = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", userId)) > 0;
        }

        // lấy danh sách vai trò
        public DataTable GetAllRoles()
        {
            return DatabaseHelper.ExecuteQuery("SELECT MaVaiTro, TenVaiTro FROM VaiTro ORDER BY MaVaiTro ASC");
        }

        // đổi mật khẩu người dùng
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

        // lấy danh sách tất cả người dùng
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

        // cập nhật trạng thái tài khoản
        public bool ToggleStatus(int userId, string status)
        {
            string sql = "UPDATE NguoiDung SET TrangThai = @Status WHERE MaNguoiDung = @Id";
            return DatabaseHelper.ExecuteNonQuery(sql,
                new SqlParameter("@Status", status),
                new SqlParameter("@Id", userId)) > 0;
        }

        private NguoiDung MapRowToUser(DataRow r)
        {
            string phone = r["SoDienThoai"] != DBNull.Value ? r["SoDienThoai"].ToString() : "";
            if (phone.StartsWith("GG_"))
            {
                phone = "";
            }

            return new NguoiDung
            {
                MaNguoiDung = Convert.ToInt32(r["MaNguoiDung"]),
                HoTen = r["HoTen"].ToString(),
                SoDienThoai = phone,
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