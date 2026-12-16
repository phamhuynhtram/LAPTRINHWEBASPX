using System;
using System.Web.UI;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class AdminMaster : MasterPage
    {
        // kiểm tra phân quyền quản trị
        protected void Page_Load(object sender, EventArgs e)
        {
            // Kiểm tra phân quyền Admin nghiêm ngặt
            if (Session["User"] == null || Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("~/Account/Login.aspx?error=unauthorized&returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                var user = (NguoiDung)Session["User"];
                litAdminName.Text = user.HoTen;
            }
        }

        // đăng xuất tài khoản quản trị
        protected void lnkAdminLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Account/Login.aspx");
        }
    }
}
