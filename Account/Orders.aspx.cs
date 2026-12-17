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
        protected int LastCancelledOrderId = 0;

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
                var user = Session["User"] as NguoiDung;
                var order = donHangDAL.GetById(orderId);
                if (order == null || user == null || order.MaNguoiDung != user.MaNguoiDung)
                {
                    return;
                }

                if (!IsCancellable(order.TrangThaiDonHang))
                {
                    pnlOrderAlert.Visible = true;
                    pnlOrderAlert.CssClass = "haute-msg-error";
                    litOrderAlert.Text = "Đơn hàng hiện tại không thể hủy. Chỉ đơn đang ở trạng thái Chờ xác nhận mới được phép hủy.";
                    LoadOrders();
                    return;
                }

                string orderCode = order.MaDonHangCode;

                if (donHangDAL.UpdateStatus(orderId, "DA_HUY"))
                {
                    LastCancelledOrderId = orderId;
                    try
                    {
                        var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                        syncType.GetMethod("NotifyFlowerUpdated").Invoke(null, null);
                        syncType.GetMethod("NotifyAdminOrderCancelled").Invoke(null, new object[] { orderCode });
                    }
                    catch { }

                    try
                    {
                        thongBaoDAL.ThemThongBaoDonHang(user.MaNguoiDung, orderId, "DA_HUY", orderCode);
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
            return statusText == "cho_xac_nhan" || statusText == "chờ xác nhận";
        }

        protected string GetStatusTextStyle(object statusTextObj)
        {
            string statusText = statusTextObj != null ? statusTextObj.ToString().Trim().ToLower() : "";
            if (statusText.Contains("hoàn thành") || statusText.Contains("hoàn tất") || statusText.Contains("đã giao"))
            {
                return "background-color: #F4EFE6; border-color: #D8C7A8; color: #6E5835;";
            }
            if (statusText.Contains("đang giao"))
            {
                return "background-color: #F5F3F0; border-color: #D8D1C7; color: #5A4F45;";
            }
            if (statusText.Contains("cắm hoa") || statusText.Contains("chuẩn bị"))
            {
                return "background-color: #F7F3EE; border-color: #DDD2C5; color: #6E4E3D;";
            }
            if (statusText.Contains("hủy"))
            {
                return "background-color: #FAF2F2; border-color: #E2C8C8; color: #872F35;";
            }
            return "background-color: #FAF6EF; border-color: #E3D5BC; color: #8C6D3F;";
        }

        // hiển thị tiến trình đơn hàng
        protected string RenderOrderTrackerHtml(object statusTextObj, object cancelReasonObj = null)
        {
            string statusText = statusTextObj != null ? statusTextObj.ToString().Trim().ToLower() : "";

            if (statusText.Contains("hủy"))
            {
                string reason = cancelReasonObj != null ? cancelReasonObj.ToString().Trim() : "";
                string reasonHtml = !string.IsNullOrEmpty(reason)
                    ? "<div class='haute-cancelled-reason'><strong>Lý do hủy:</strong> " + Server.HtmlEncode(reason) + "</div>"
                    : "";
                return "<div class='haute-cancelled-banner'>"
                    + "<div class='haute-cancelled-icon'>"
                    + "<svg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='currentColor' stroke-width='2.2' stroke-linecap='round' stroke-linejoin='round'><line x1='18' y1='6' x2='6' y2='18' /><line x1='6' y1='6' x2='18' y2='18' /></svg>"
                    + "</div>"
                    + "<div class='haute-cancelled-body'>"
                    + "<div class='haute-cancelled-title'>Đơn hàng này đã được hủy.</div>"
                    + reasonHtml
                    + "</div>"
                    + "</div>";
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