using System;
using System.IO;
using System.Text.RegularExpressions;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class UserProfile : Page
    {
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                LoadUserInfo();
            }
        }

        private void ShowMessage(string message, bool isError = false)
        {
            pnlMsg.Visible = true;
            pnlMsg.CssClass = isError ? "haute-msg-error" : "";
            litMsg.Text = message;
        }

        // tải thông tin cá nhân
        private void LoadUserInfo()
        {
            var user = (NguoiDung)Session["User"];
            var freshUser = nguoiDungDAL.GetById(user.MaNguoiDung);
            if (freshUser != null)
            {
                user = freshUser;
                Session["User"] = freshUser;
            }

            bool isGoogleTempPhone = !string.IsNullOrEmpty(user.SoDienThoai) && user.SoDienThoai.StartsWith("GG_");
            string displayPhone = isGoogleTempPhone ? "" : user.SoDienThoai;

            litVipName.Text = user.HoTen;
            litVipPhone.Text = displayPhone;
            litVipPoints.Text = user.DiemTichLuy.ToString();
            litSidebarName.Text = user.HoTen;

            bool hasValidAvatar = false;
            if (!string.IsNullOrWhiteSpace(user.AnhDaiDien))
            {
                string rawAvatar = user.AnhDaiDien.Trim();

                if (rawAvatar.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                    rawAvatar.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                {
                    imgProfileAvatar.ImageUrl = rawAvatar;
                    hasValidAvatar = true;
                }
                else
                {
                    string candidate = rawAvatar.StartsWith("~") || rawAvatar.StartsWith("/")
                        ? rawAvatar
                        : "~/" + rawAvatar.TrimStart('/');

                    try
                    {
                        string physicalPath = Server.MapPath(candidate);
                        if (!string.IsNullOrEmpty(physicalPath) && File.Exists(physicalPath))
                        {
                            imgProfileAvatar.ImageUrl = candidate;
                            hasValidAvatar = true;
                        }
                    }
                    catch
                    {
                        hasValidAvatar = false;
                    }
                }
            }

            if (hasValidAvatar)
            {
                imgProfileAvatar.Visible = true;
                pnlProfileInitials.Visible = false;
            }
            else
            {
                imgProfileAvatar.Visible = false;
                pnlProfileInitials.Visible = true;
                string cleanName = (user.HoTen ?? "").Replace("(Admin)", "").Trim();
                string[] parts = cleanName.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                litProfileInitial.Text = parts.Length > 0
                    ? parts[parts.Length - 1].Substring(0, 1).ToUpper()
                    : "U";
            }

            txtName.Text = user.HoTen;
            txtPhone.Text = displayPhone;
            txtEmail.Text = user.Email;
            txtAddress.Text = user.DiaChi;
        }

        // cập nhật thông tin cá nhân
        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            var user = (NguoiDung)Session["User"];
            string newName = txtName.Text.Trim();
            string newPhone = txtPhone.Text.Trim();
            string newEmail = txtEmail.Text.Trim();
            string newAddress = txtAddress.Text.Trim();

            if (string.IsNullOrEmpty(newName))
            {
                ShowMessage("Vui lòng nhập họ và tên!", true);
                return;
            }

            bool isGoogleTempPhone = !string.IsNullOrEmpty(user.SoDienThoai) && user.SoDienThoai.StartsWith("GG_");

            if (!string.IsNullOrEmpty(newPhone))
            {
                if (!Regex.IsMatch(newPhone, @"^0\d{9,10}$"))
                {
                    ShowMessage("Số điện thoại không hợp lệ (phải bắt đầu bằng số 0 và gồm 10–11 chữ số)!", true);
                    return;
                }
                user.SoDienThoai = newPhone;
            }
            else
            {
                if (!isGoogleTempPhone)
                {
                    ShowMessage("Số điện thoại không được để trống!", true);
                    return;
                }
            }

            user.HoTen = newName;
            user.Email = newEmail;
            user.DiaChi = newAddress;

            try
            {
                if (nguoiDungDAL.UpdateProfile(user))
                {
                    Session["User"] = user;
                    ShowMessage("Cập nhật thông tin cá nhân thành công!", false);
                    LoadUserInfo();
                }
                else
                {
                    ShowMessage("Không thể cập nhật thông tin. Vui lòng thử lại!", true);
                }
            }
            catch (Exception ex)
            {
                if (ex.Message.IndexOf("UNIQUE", StringComparison.OrdinalIgnoreCase) >= 0 ||
                    ex.Message.IndexOf("duplicate", StringComparison.OrdinalIgnoreCase) >= 0)
                {
                    ShowMessage("Số điện thoại hoặc Email này đã được sử dụng cho tài khoản khác!", true);
                }
                else
                {
                    ShowMessage("Lỗi cập nhật: " + ex.Message, true);
                }
            }
        }

        // đổi mật khẩu
        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            var user = (NguoiDung)Session["User"];
            string oldPass = txtOldPass.Text;
            string newPass = txtNewPass.Text;
            string confirm = txtConfirmPass.Text;

            if (string.IsNullOrEmpty(oldPass) || string.IsNullOrEmpty(newPass))
            {
                ShowMessage("Vui lòng nhập mật khẩu hiện tại và mật khẩu mới!", true);
                return;
            }

            if (newPass != confirm)
            {
                ShowMessage("Mật khẩu xác nhận không trùng khớp!", true);
                return;
            }

            if (nguoiDungDAL.ChangePassword(user.MaNguoiDung, oldPass, newPass))
            {
                ShowMessage("Đổi mật khẩu thành công!", false);
            }
            else
            {
                ShowMessage("Mật khẩu hiện tại không chính xác!", true);
            }
        }
    }
}