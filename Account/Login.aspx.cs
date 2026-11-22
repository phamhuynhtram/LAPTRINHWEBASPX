using System;
using System.Collections.Generic;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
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
                    litAlertMsg.Text = "Trang này cần quyền quản trị viên (Admin). Vui lòng đăng nhập bằng tài khoản Admin!";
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

                // Ghi nhớ 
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
                try
                {
                    string[] parts = token.Split('.');
                    if (parts.Length > 1)
                    {
                        // Chuyển Base64Url của JWT sang Base64 chuẩn
                        string payload = parts[1].Replace('-', '+').Replace('_', '/');
                        switch (payload.Length % 4)
                        {
                            case 2: payload += "=="; break;
                            case 3: payload += "="; break;
                        }

                        byte[] bytes = Convert.FromBase64String(payload);
                        string json = Encoding.UTF8.GetString(bytes);

                        // Đọc dữ liệu thật từ Google Token
                        JavaScriptSerializer serializer = new JavaScriptSerializer();
                        var data = serializer.Deserialize<Dictionary<string, object>>(json);

                        string expectedClientId = "765441723619-uinadd7j8f8tomt38399p5gcdafdtmcs.apps.googleusercontent.com";
                        string aud = data.ContainsKey("aud") ? data["aud"].ToString() : "";

                        if (aud == expectedClientId && data.ContainsKey("email"))
                        {
                            string googleId = data.ContainsKey("sub") ? data["sub"].ToString() : Guid.NewGuid().ToString();
                            string email = data["email"].ToString();
                            string name = data.ContainsKey("name") ? data["name"].ToString() : email.Split('@')[0];
                            string avatar = data.ContainsKey("picture") ? data["picture"].ToString() : "/Content/images/user-default.png";

                            NguoiDung user = nguoiDungDAL.LoginOrRegisterGoogle(googleId, email, name, avatar);
                            Session["User"] = user;
                            Session["UserId"] = user.MaNguoiDung;
                            Session["UserRole"] = user.TenVaiTro;

                            RedirectAfterLogin(user);
                            return;
                        }
                    }
                }
                catch (Exception ex)
                {
                    pnlAlert.Visible = true;
                    litAlertMsg.Text = "Lỗi xác thực Google: " + ex.Message;
                    return;
                }
            }

            pnlAlert.Visible = true;
            litAlertMsg.Text = "Đăng nhập Google không thành công. Vui lòng thử lại hoặc đăng nhập bằng Số điện thoại.";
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