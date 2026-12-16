using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;

namespace HuynhTramFlowers.Data
{
    public static class DatabaseHelper
    {
        public static string ConnectionString
        {
            get
            {
                var connStr = ConfigurationManager.ConnectionStrings["HuynhTramFlowersDBConnectionString"];
                if (connStr != null && !string.IsNullOrEmpty(connStr.ConnectionString))
                {
                    return connStr.ConnectionString;
                }
                
                return @"Server=(localdb)\MSSQLLocalDB;Database=HuynhTramFlowersDB;Integrated Security=True;MultipleActiveResultSets=True;TrustServerCertificate=True;";
            }
        }

        // mở kết nối csdl
        public static SqlConnection GetConnection()
        {
            var conn = new SqlConnection(ConnectionString);
            if (conn.State != ConnectionState.Open)
            {
                conn.Open();
            }
            return conn;
        }

        // thực thi truy vấn trả về bảng
        public static DataTable ExecuteQuery(string sql, params SqlParameter[] parameters)
        {
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                using (var adapter = new SqlDataAdapter(cmd))
                {
                    var dt = new DataTable();
                    adapter.Fill(dt);
                    return dt;
                }
            }
        }

        // thực thi câu lệnh sql
        public static int ExecuteNonQuery(string sql, params SqlParameter[] parameters)
        {
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                return cmd.ExecuteNonQuery();
            }
        }

        // thực thi truy vấn trả về một giá trị
        public static object ExecuteScalar(string sql, params SqlParameter[] parameters)
        {
            using (var conn = GetConnection())
            using (var cmd = new SqlCommand(sql, conn))
            {
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                return cmd.ExecuteScalar();
            }
        }

        // tạo chuỗi muối ngẫu nhiên
        public static string GenerateSalt(int length = 16)
        {
            byte[] saltBytes = new byte[length];
            using (var rng = new RNGCryptoServiceProvider())
            {
                rng.GetBytes(saltBytes);
            }
            return Convert.ToBase64String(saltBytes);
        }

        // băm mật khẩu với muối
        public static string HashPassword(string password, string salt)
        {
            if (string.IsNullOrEmpty(password)) return string.Empty;
            using (var sha256 = SHA256.Create())
            {
                byte[] combinedBytes = Encoding.UTF8.GetBytes(password + salt);
                byte[] hashBytes = sha256.ComputeHash(combinedBytes);
                return Convert.ToBase64String(hashBytes);
            }
        }

        // xác thực mật khẩu người dùng
        public static bool VerifyPassword(string enteredPassword, string salt, string storedHash)
        {
            if (string.IsNullOrEmpty(enteredPassword) || string.IsNullOrEmpty(storedHash))
                return false;
            string computedHash = HashPassword(enteredPassword, salt);
            return string.Equals(computedHash, storedHash, StringComparison.Ordinal);
        }
    }
}
