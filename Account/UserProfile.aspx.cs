using System;
using System.IO;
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

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            var user = (NguoiDung)Session["User"];
            user.HoTen = txtName.Text.Trim();
            user.Email = txtEmail.Text.Trim();
            user.DiaChi = txtAddress.Text.Trim();

            if (nguoiDungDAL.UpdateProfile(user))
            {
                Session["User"] = user;
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert alert-success py-2 mb-3";
                litMsg.Text = "Cập nhật thông tin cá nhân thành công!";
                LoadUserInfo();
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            var user = (NguoiDung)Session["User"];
            string oldPass = txtOldPass.Text;
            string newPass = txtNewPass.Text;
            string confirm = txtConfirmPass.Text;

            if (string.IsNullOrEmpty(oldPass) || string.IsNullOrEmpty(newPass))
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert alert-danger py-2 mb-3";
                litMsg.Text = "Vui lòng nhập mật khẩu hiện tại và mật khẩu mới!";
                return;
            }

            if (newPass != confirm)
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert alert-danger py-2 mb-3";
                litMsg.Text = "Mật khẩu xác nhận không trùng khớp!";
                return;
            }

            if (nguoiDungDAL.ChangePassword(user.MaNguoiDung, oldPass, newPass))
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert alert-success py-2 mb-3";
                litMsg.Text = "Đổi mật khẩu thành công!";
            }
            else
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert alert-danger py-2 mb-3";
                litMsg.Text = "Mật khẩu hiện tại không chính xác!";
            }
        }
    }
}