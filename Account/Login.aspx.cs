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
        private GioHangDAL gioHangDAL = new GioHangDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;

            if (!IsPostBack)
            {
                if (Request.QueryString["error"] == "unauthorized")
                {
                    ShowNotifyModal("Yêu Cầu Quyền Truy Cập", "Khu vực này chỉ dành cho Quản trị viên (Admin). Vui lòng đăng nhập bằng tài khoản quản trị!", true);
                }
                else if (Request.QueryString["reset"] == "success")
                {
                    ShowNotifyModal("Đặt Lại Mật Khẩu Thành Công", "Mật khẩu mới của bạn đã được cập nhật. Vui lòng đăng nhập lại bằng mật khẩu mới!", false);
                }
            }
        }

        private void ShowNotifyModal(string title, string message, bool isError = true)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
            pnlIconSuccess.Visible = !isError;
            pnlIconError.Visible = isError;
        }

        // đăng nhập
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string loginInput = txtPhone.Text.Trim();
            string pass = txtPassword.Text;

            if (string.IsNullOrEmpty(loginInput) || string.IsNullOrEmpty(pass))
            {
                ShowNotifyModal("Thiếu Thông Tin", "Vui lòng nhập đầy đủ Số điện thoại (hoặc Email) và Mật khẩu để tiếp tục!", true);
                return;
            }

            bool isLocked;
            NguoiDung user = nguoiDungDAL.Login(loginInput, pass, out isLocked);
            if (isLocked)
            {
                ShowNotifyModal("Tài Khoản Đã Bị Khóa", "Tài khoản của bạn hiện đang bị khóa. Vui lòng liên hệ quản trị viên HAUTE Flowers để được hỗ trợ!", true);
                return;
            }
            if (user != null)
            {
                Session["User"] = user;
                Session["UserId"] = user.MaNguoiDung;
                Session["UserRole"] = user.TenVaiTro;

                var sessionCart = Session["Cart"] as List<GioHangItem>;
                Session["Cart"] = gioHangDAL.MergeAndSyncOnLogin(user.MaNguoiDung, sessionCart);

                if (chkRememberMe.Checked)
                {
                    string tokenValue = !string.IsNullOrEmpty(user.SoDienThoai) ? user.SoDienThoai : user.Email;
                    HttpCookie cookie = new HttpCookie("HT_UserToken", tokenValue);
                    cookie.Expires = DateTime.Now.AddDays(30);
                    Response.Cookies.Add(cookie);
                }

                RedirectAfterLogin(user);
            }
            else
            {
                ShowNotifyModal("Đăng Nhập Không Thành Công", "Số điện thoại, email hoặc mật khẩu chưa chính xác. Vui lòng kiểm tra lại!", true);
            }
        }

        // đăng nhập bằng google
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
                        string payload = parts[1].Replace('-', '+').Replace('_', '/');
                        switch (payload.Length % 4)
                        {
                            case 2: payload += "=="; break;
                            case 3: payload += "="; break;
                        }

                        byte[] bytes = Convert.FromBase64String(payload);
                        string json = Encoding.UTF8.GetString(bytes);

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
                            if (user == null || !string.Equals(user.TrangThai, "HoatDong", StringComparison.OrdinalIgnoreCase))
                            {
                                ShowNotifyModal("Tài Khoản Đã Bị Khóa", "Tài khoản của bạn hiện đang bị khóa. Vui lòng liên hệ quản trị viên HAUTE Flowers để được hỗ trợ!", true);
                                return;
                            }
                            Session["User"] = user;
                            Session["UserId"] = user.MaNguoiDung;
                            Session["UserRole"] = user.TenVaiTro;

                            var sessionCart = Session["Cart"] as List<GioHangItem>;
                            Session["Cart"] = gioHangDAL.MergeAndSyncOnLogin(user.MaNguoiDung, sessionCart);

                            RedirectAfterLogin(user);
                            return;
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowNotifyModal("Lỗi Xác Thực Google", ex.Message, true);
                    return;
                }
            }

            ShowNotifyModal("Đăng Nhập Google Thất Bại", "Không thể xác thực tài khoản Google. Vui lòng thử lại!", true);
        }

        // điều hướng sau đăng nhập
        private void RedirectAfterLogin(NguoiDung user)
        {
            string returnUrl = Request.QueryString["returnUrl"];
            if (!string.IsNullOrEmpty(returnUrl))
            {
                Response.Redirect(returnUrl);
            }
            else if (user.TenVaiTro == "Admin")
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