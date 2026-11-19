using System;
using System.Collections.Generic;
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
                if (!string.IsNullOrEmpty(user.AnhDaiDien))
                {
                    imgAvatar.ImageUrl = user.AnhDaiDien;
                }

                // Kiểm tra vai trò Admin
                if (Session["UserRole"] != null && Session["UserRole"].ToString() == "Admin")
                {
                    phAdminLink.Visible = true;
                }
                else
                {
                    phAdminLink.Visible = false;
                }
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

            // Xóa Cookie ghi nhớ nếu có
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
