using System;
using System.Collections.Generic;
using System.IO;
using System.Web;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class SiteMaster : MasterPage
    {
        private GioHangDAL gioHangDAL = new GioHangDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckUserLogin();
                UpdateCartCount();
            }
        }

        // kiểm tra đăng nhập và hiển thị hồ sơ
        private void CheckUserLogin()
        {
            if (Session["User"] != null)
            {
                var user = (NguoiDung)Session["User"];
                pnlGuest.Visible = false;
                pnlUser.Visible = true;
                litUserName.Text = user.HoTen;

                bool hasValidAvatar = false;
                if (!string.IsNullOrWhiteSpace(user.AnhDaiDien))
                {
                    string rawAvatar = user.AnhDaiDien.Trim();

                    if (rawAvatar.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
                        rawAvatar.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                    {
                        imgAvatar.ImageUrl = rawAvatar;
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
                                imgAvatar.ImageUrl = candidate;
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
                    imgAvatar.Visible = true;
                    pnlAvatarInitials.Visible = false;
                }
                else
                {
                    imgAvatar.Visible = false;
                    pnlAvatarInitials.Visible = true;
                    string cleanName = (user.HoTen ?? "").Replace("(Admin)", "").Trim();
                    string[] parts = cleanName.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                    litAvatarInitial.Text = parts.Length > 0
                        ? parts[parts.Length - 1].Substring(0, 1).ToUpper()
                        : "U";
                }

                phAdminLink.Visible = (Session["UserRole"] != null && Session["UserRole"].ToString() == "Admin");
            }
            else
            {
                pnlGuest.Visible = true;
                pnlUser.Visible = false;
                phAdminLink.Visible = false;
            }
        }

        // cập nhật số lượng giỏ hàng
        public void UpdateCartCount()
        {
            if (Session["User"] != null && Session["Cart"] == null)
            {
                var user = (NguoiDung)Session["User"];
                Session["Cart"] = gioHangDAL.GetCartByUserId(user.MaNguoiDung);
            }

            int count = 0;
            if (Session["Cart"] != null)
            {
                var cart = (List<GioHangItem>)Session["Cart"];
                foreach (var item in cart)
                {
                    count += item.SoLuong;
                }
            }
            cartCountBadge.InnerText = count.ToString();
        }

        // đăng xuất tài khoản
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            if (Request.Cookies["HT_UserToken"] != null)
            {
                var cookie = new HttpCookie("HT_UserToken")
                {
                    Expires = DateTime.Now.AddDays(-1)
                };
                Response.Cookies.Add(cookie);
            }

            Response.Redirect("~/Default.aspx");
        }
    }
}