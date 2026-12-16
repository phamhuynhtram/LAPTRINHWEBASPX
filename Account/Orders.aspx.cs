using System;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Orders : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        private ThongBaoDAL thongBaoDAL = new ThongBaoDAL();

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

        // tải danh sách đơn hàng
        private void LoadOrders()
        {
            var user = (NguoiDung)Session["User"];
            var orders = donHangDAL.GetByUserId(user.MaNguoiDung);

            if (orders == null || orders.Count == 0)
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

        // hủy đơn hàng
        protected void rptOrders_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelOrder")
            {
                int orderId = Convert.ToInt32(e.CommandArgument);
                var order = donHangDAL.GetById(orderId);
                string orderCode = order != null ? order.MaDonHangCode : null;

                if (donHangDAL.UpdateStatus(orderId, "DA_HUY"))
                {
                    try
                    {
                        var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                        syncType.GetMethod("NotifyFlowerUpdated").Invoke(null, null);
                        syncType.GetMethod("NotifyAdminOrderCancelled").Invoke(null, new object[] { orderCode });
                    }
                    catch { }

                    try
                    {
                        var user = (NguoiDung)Session["User"];
                        if (user != null)
                        {
                            thongBaoDAL.ThemThongBaoDonHang(user.MaNguoiDung, orderId, "DA_HUY", orderCode);
                        }
                    }
                    catch { }

                    pnlOrderAlert.Visible = true;
                    pnlOrderAlert.CssClass = "";
                    litOrderAlert.Text = "Đã hủy đơn hàng thành công.";
                }
                LoadOrders();
            }
        }

        // kiểm tra điều kiện hủy đơn
        protected bool IsCancellable(object statusTextObj)
        {
            if (statusTextObj == null) return false;
            string statusText = statusTextObj.ToString().Trim().ToLower();
            return statusText.Contains("chờ xác nhận") || statusText.Contains("chờ xử lý");
        }

        protected string GetStatusTextStyle(object statusTextObj)
        {
            string statusText = statusTextObj != null ? statusTextObj.ToString().Trim().ToLower() : "";
            if (statusText.Contains("hoàn thành") || statusText.Contains("hoàn tất") || statusText.Contains("đã giao"))
            {
                return "font-size: 13px; color: #2E6F40;";
            }
            if (statusText.Contains("đang giao") || statusText.Contains("cắm hoa") || statusText.Contains("chuẩn bị") || statusText.Contains("xác nhận"))
            {
                return "font-size: 13px; color: #9C7228;";
            }
            if (statusText.Contains("hủy"))
            {
                return "font-size: 13px; color: #9E3B3B;";
            }
            return "font-size: 13px; color: #872F35;";
        }

        // hiển thị tiến trình đơn hàng
        protected string RenderOrderTrackerHtml(object statusTextObj)
        {
            string statusText = statusTextObj != null ? statusTextObj.ToString().Trim().ToLower() : "";

            if (statusText.Contains("hủy"))
            {
                return "<div class='text-center py-2' style='color: #9E3B3B; font-size: 13px; font-weight: 600;'>Đơn hàng này đã được hủy.</div>";
            }

            int currentStep = 1;
            if (statusText.Contains("hoàn tất") || statusText.Contains("hoàn thành") || statusText.Contains("đã giao"))
            {
                currentStep = 4;
            }
            else if (statusText.Contains("đang giao"))
            {
                currentStep = 3;
            }
            else if (statusText.Contains("cắm hoa") || statusText.Contains("chuẩn bị") || statusText.Contains("đã xác nhận"))
            {
                currentStep = 2;
            }

            string[] labels = { "Chờ xác nhận", "Đang cắm hoa", "Đang giao hoa", "Hoàn tất" };
            StringBuilder sb = new StringBuilder();
            sb.Append("<div class='tracker-steps'>");

            for (int i = 1; i <= 4; i++)
            {
                string stepClass = "tracker-step";
                string circleContent = i.ToString();

                if (i < currentStep)
                {
                    stepClass += " completed";
                    circleContent = "✓";
                }
                else if (i == currentStep)
                {
                    stepClass += " current";
                    circleContent = "✓";
                }

                sb.AppendFormat("<div class='{0}'>", stepClass);
                sb.AppendFormat("<div class='tracker-circle'>{0}</div>", circleContent);
                sb.AppendFormat("<div class='tracker-label'>{0}</div>", labels[i - 1]);
                sb.Append("</div>");
            }

            sb.Append("</div>");
            return sb.ToString();
        }
    }
}