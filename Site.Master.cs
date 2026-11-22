using System;
using System.Collections.Generic;
using System.IO;
using System.Web;
using System.Web.UI;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CheckUserLogin();
                UpdateCartCount();
            }
        }

        private void CheckUserLogin()
        {
            if (Session["User"] != null)
            {
                var user = (NguoiDung)Session["User"];
                pnlGuest.Visible = false;
                pnlUser.Visible = true;
                litUserName.Text = user.HoTen;

                bool hasValidAvatar = false;
                if (!string.IsNullOrEmpty(user.AnhDaiDien))
                {
                    string candidate = user.AnhDaiDien.StartsWith("~") || user.AnhDaiDien.StartsWith("/")
                        ? user.AnhDaiDien
                        : "~/" + user.AnhDaiDien.TrimStart('/');

                    if (candidate.StartsWith("http", StringComparison.OrdinalIgnoreCase) || File.Exists(Server.MapPath(candidate)))
                    {
                        imgAvatar.ImageUrl = candidate;
                        hasValidAvatar = true;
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

        public void UpdateCartCount()
        {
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