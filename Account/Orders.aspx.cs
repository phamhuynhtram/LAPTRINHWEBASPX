using System;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Orders : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            var user = (NguoiDung)Session["User"];
            var orders = donHangDAL.GetByUserId(user.MaNguoiDung);

            if (orders.Count == 0)
            {
                pnlNoOrders.Visible = true;
                rptOrders.Visible = false;
            }
            else
            {
                pnlNoOrders.Visible = false;
                rptOrders.Visible = true;
                rptOrders.DataSource = orders;
                rptOrders.DataBind();
            }
        }
    }
}
