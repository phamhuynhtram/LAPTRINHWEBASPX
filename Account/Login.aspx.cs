using System;
using System.Web;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Login : Page
    {
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["error"] == "unauthorized")
                {
                    pnlAlert.Visible = true;
                    litAlertMsg.Text = "Khu vực này yêu cầu quyền Quản trị viên (Admin). Vui lòng đăng nhập bằng tài khoản Admin.";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string phone = txtPhone.Text.Trim();
            string pass = txtPassword.Text;

            if (string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(pass))
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Số điện thoại và Mật khẩu!";
                return;
            }

            NguoiDung user = nguoiDungDAL.Login(phone, pass);
            if (user != null)
            {
                // Lưu session
                Session["User"] = user;
                Session["UserId"] = user.MaNguoiDung;
                Session["UserRole"] = user.TenVaiTro;

                // Ghi nhớ cookie nếu check
                if (chkRememberMe.Checked)
                {
                    HttpCookie cookie = new HttpCookie("HT_UserToken", user.SoDienThoai);
                    cookie.Expires = DateTime.Now.AddDays(30);
                    Response.Cookies.Add(cookie);
                }

                RedirectAfterLogin(user);
            }
            else
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Số điện thoại hoặc mật khẩu không chính xác. Vui lòng thử lại!";
            }
        }

        protected void btnDemoGoogle_Click(object sender, EventArgs e)
        {
            // Giả lập người dùng Google để demo thuận tiện
            string googleId = "GOOGLE_DEMO_998877";
            string email = "huynhtram.customer@gmail.com";
            string name = "Phạm Huỳnh Trâm (Khách Google)";
            string avatar = "/Content/images/user-default.png";

            NguoiDung user = nguoiDungDAL.LoginOrRegisterGoogle(googleId, email, name, avatar);
            Session["User"] = user;
            Session["UserId"] = user.MaNguoiDung;
            Session["UserRole"] = user.TenVaiTro;

            RedirectAfterLogin(user);
        }

        protected void btnGoogleCallback_Click(object sender, EventArgs e)
        {
            string token = hfGoogleToken.Value;
            if (!string.IsNullOrEmpty(token))
            {
                // Giải mã payload jwt cơ bản
                try
                {
                    string[] parts = token.Split('.');
                    if (parts.Length > 1)
                    {
                        string payload = parts[1];
                        while (payload.Length % 4 != 0) payload += "=";
                        byte[] bytes = Convert.FromBase64String(payload);
                        string json = System.Text.Encoding.UTF8.GetString(bytes);

                        string googleId = "GG_" + Guid.NewGuid().ToString().Substring(0, 8);
                        string email = "googleuser@gmail.com";
                        string name = "Khách hàng Google";

                        NguoiDung user = nguoiDungDAL.LoginOrRegisterGoogle(googleId, email, name, "/Content/images/user-default.png");
                        Session["User"] = user;
                        Session["UserId"] = user.MaNguoiDung;
                        Session["UserRole"] = user.TenVaiTro;

                        RedirectAfterLogin(user);
                        return;
                    }
                }
                catch
                {
                }
            }

            pnlAlert.Visible = true;
            litAlertMsg.Text = "Đăng nhập Google không thành công. Vui lòng đăng nhập bằng Số điện thoại.";
        }

        private void RedirectAfterLogin(NguoiDung user)
        {
            string returnUrl = Request.QueryString["returnUrl"];
            if (!string.IsNullOrEmpty(returnUrl))
            {
                Response.Redirect(returnUrl);
            }
            else
            {
                if (user.TenVaiTro == "Admin")
                {
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
                else
                {
                    Response.Redirect("~/Default.aspx");
                }
            }
        }
    }
}
