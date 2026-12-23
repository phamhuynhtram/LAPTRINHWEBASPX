using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageOrders : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        private ThongBaoDAL thongBaoDAL = new ThongBaoDAL();
        public DonHang CurrentSelectedOrder { get; set; }

        private static readonly Dictionary<string, int> StatusStepOrder = new Dictionary<string, int>
        {
            { "CHO_XAC_NHAN", 1 },
            { "DANG_CAM_HOA", 2 },
            { "DANG_GIAO", 3 },
            { "HOAN_TAT", 4 },
            { "DA_HUY", 99 }
        };

        // xử lý tải trang đơn hàng
        protected void Page_Load(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null)
                {
                    int oId;
                    if (int.TryParse(Request.QueryString["id"], out oId))
                    {
                        ShowOrderDetail(oId);
                    }
                }
                LoadOrders();
            }
            else if (ViewState["SelectedOrderId"] != null && pnlOrderDetailModal.Visible)
            {
                CurrentSelectedOrder = donHangDAL.GetById((int)ViewState["SelectedOrderId"]);
            }
        }

        private void ShowNotifyModal(string title, string message, bool isError = false)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
            pnlIconSuccess.Visible = !isError;
            pnlIconError.Visible = isError;
        }

        // tải danh sách đơn hàng
        private void LoadOrders()
        {
            string status = ddlStatusFilter.SelectedValue;
            var orders = donHangDAL.GetAll(status);
            gvOrders.DataSource = orders;
            gvOrders.DataBind();
        }

        // lọc đơn hàng theo trạng thái
        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlOrderDetailModal.Visible = false;
            pnlCancelOrderModal.Visible = false;
            LoadOrders();
        }

        protected void btnHiddenRefresh_Click(object sender, EventArgs e)
        {
            LoadOrders();
            upOrders.Update();
        }

        protected bool CanAdminCancel(object statusObj)
        {
            string s = statusObj != null ? statusObj.ToString().Trim() : "";
            return s != "HOAN_TAT" && s != "DA_HUY";
        }

        // xem chi tiết đơn hàng
        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                pnlNotifyModal.Visible = false;
                pnlCancelOrderModal.Visible = false;
                int orderId = Convert.ToInt32(e.CommandArgument);
                ShowOrderDetail(orderId);
            }
            else if (e.CommandName == "OpenCancelModal")
            {
                pnlNotifyModal.Visible = false;
                int orderId = Convert.ToInt32(e.CommandArgument);
                var order = donHangDAL.GetById(orderId);
                if (order == null) return;

                if (!CanAdminCancel(order.TrangThaiDonHang))
                {
                    ShowNotifyModal("Không Thể Hủy Đơn", "Không thể hủy đơn hàng đã hoàn tất hoặc đã hủy.", true);
                    return;
                }

                hfCancelOrderId.Value = order.MaDonHang.ToString();
                litCancelOrderCode.Text = Server.HtmlEncode(order.MaDonHangCode ?? ("#" + order.MaDonHang));
                string customerName = !string.IsNullOrWhiteSpace(order.TenNguoiDat) ? order.TenNguoiDat : order.HoTenNguoiNhan;
                litCancelCustomer.Text = Server.HtmlEncode(customerName ?? "");
                litCancelPhone.Text = Server.HtmlEncode(order.SoDienThoaiNguoiNhan ?? "");
                string bouquetsSummary = (order.ChiTiet != null && order.ChiTiet.Count > 0)
                    ? string.Join(", ", order.ChiTiet.Select(i => i.TenBoHoa + " (x" + i.SoLuong + ")"))
                    : "Không có dữ liệu bó hoa";
                litCancelBouquets.Text = Server.HtmlEncode(bouquetsSummary);
                litCancelTotal.Text = string.Format("{0:#,##0} đ", order.TongThanhToan);

                if (!string.IsNullOrWhiteSpace(order.GhiChu))
                {
                    pnlCancelOrderNote.Visible = true;
                    litCancelNote.Text = Server.HtmlEncode(order.GhiChu);
                }
                else
                {
                    pnlCancelOrderNote.Visible = false;
                    litCancelNote.Text = "";
                }

                txtCancelReason.Text = "";
                lblCancelReasonError.Visible = false;
                lblCancelReasonError.Text = "";
                pnlCancelOrderModal.Visible = true;
            }
        }

        protected void btnDismissCancelModal_Click(object sender, EventArgs e)
        {
            pnlCancelOrderModal.Visible = false;
            hfCancelOrderId.Value = "0";
            txtCancelReason.Text = "";
            lblCancelReasonError.Visible = false;
        }

        protected void btnConfirmAdminCancel_Click(object sender, EventArgs e)
        {
            int orderId;
            if (!int.TryParse(hfCancelOrderId.Value, out orderId) || orderId <= 0)
            {
                pnlCancelOrderModal.Visible = false;
                return;
            }

            string reason = (txtCancelReason.Text ?? "").Trim();
            if (string.IsNullOrEmpty(reason))
            {
                lblCancelReasonError.Visible = true;
                lblCancelReasonError.Text = "Vui lòng nhập lý do hủy đơn hàng.";
                return;
            }

            var order = donHangDAL.GetById(orderId);
            if (order == null)
            {
                pnlCancelOrderModal.Visible = false;
                return;
            }

            if (!CanAdminCancel(order.TrangThaiDonHang))
            {
                pnlCancelOrderModal.Visible = false;
                ShowNotifyModal("Không Thể Hủy Đơn", "Đơn hàng đã hoàn tất hoặc đã được hủy trước đó.", true);
                LoadOrders();
                return;
            }

            if (donHangDAL.UpdateStatus(orderId, "DA_HUY", null, reason))
            {
                try
                {
                    var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                    syncType.GetMethod("NotifyFlowerUpdated").Invoke(null, null);
                    syncType.GetMethod("NotifyOrdersUpdated").Invoke(null, null);
                    if (order.MaNguoiDung > 0)
                    {
                        thongBaoDAL.ThemThongBaoDonHang(order.MaNguoiDung, orderId, "DA_HUY", order.MaDonHangCode, reason);
                        string rtMsg = "Đơn hàng " + order.MaDonHangCode + " đã bị hủy. Lý do: " + reason;
                        syncType.GetMethod("NotifyOrderStatusChanged").Invoke(null, new object[] { order.MaNguoiDung, order.MaDonHangCode, "DA_HUY", rtMsg });
                    }
                }
                catch { }

                pnlCancelOrderModal.Visible = false;
                hfCancelOrderId.Value = "0";
                pnlOrderDetailModal.Visible = false;
                string cleanCode = (order.MaDonHangCode ?? orderId.ToString()).TrimStart('#');
                ShowNotifyModal("Đã Hủy Đơn Hàng", "Đã hủy đơn hàng #" + cleanCode + " thành công.");
                LoadOrders();
            }
            else
            {
                ShowNotifyModal("Hủy Đơn Thất Bại", "Không thể hủy đơn hàng này lúc này.", true);
            }
        }

        // hiển thị chi tiết đơn hàng
        private void ShowOrderDetail(int orderId)
        {
            CurrentSelectedOrder = donHangDAL.GetById(orderId);
            if (CurrentSelectedOrder != null)
            {
                pnlOrderDetailModal.Visible = true;
                rptModalItems.DataSource = CurrentSelectedOrder.ChiTiet;
                rptModalItems.DataBind();

                ViewState["SelectedOrderId"] = orderId;
                ConfigureSmartStatusControls(CurrentSelectedOrder);
            }
        }

        // thiết lập bước trạng thái đơn hàng
        private void ConfigureSmartStatusControls(DonHang order)
        {
            string curStatus = order.TrangThaiDonHang;
            string curPayment = order.TrangThaiThanhToan;

            int currentStep = StatusStepOrder.ContainsKey(curStatus) ? StatusStepOrder[curStatus] : 1;
            foreach (ListItem item in ddlUpdateStatus.Items)
            {
                int itemStep = StatusStepOrder.ContainsKey(item.Value) ? StatusStepOrder[item.Value] : 1;
                item.Enabled = (item.Value == "DA_HUY") || (itemStep >= currentStep);
            }

            if (ddlUpdateStatus.Items.FindByValue(curStatus) != null)
            {
                ddlUpdateStatus.SelectedValue = curStatus;
            }
            ddlUpdatePayment.SelectedValue = curPayment;

            bool isFinalState = (curStatus == "HOAN_TAT" || curStatus == "DA_HUY");
            ddlUpdateStatus.Enabled = !isFinalState;
            ddlUpdatePayment.Enabled = !isFinalState;
            btnSaveStatus.Visible = !isFinalState;

            if (isFinalState)
            {
                btnQuickNextStep.Visible = false;
                lblStatusHint.Text = curStatus == "HOAN_TAT"
                    ? "Đơn hàng đã hoàn tất và chốt doanh thu, không thể chỉnh sửa."
                    : "Đơn hàng đã hủy, không thể chỉnh sửa.";
                return;
            }

            lblStatusHint.Text = "Chọn Hoàn tất sẽ tự động đánh dấu Đã thanh toán.";
            btnQuickNextStep.Visible = true;

            switch (curStatus)
            {
                case "CHO_XAC_NHAN":
                    btnQuickNextStep.Text = "Duyệt & Cắm hoa →";
                    btnQuickNextStep.CommandArgument = "DANG_CAM_HOA";
                    break;
                case "DANG_CAM_HOA":
                    btnQuickNextStep.Text = "Bắt đầu giao hoa →";
                    btnQuickNextStep.CommandArgument = "DANG_GIAO";
                    break;
                case "DANG_GIAO":
                    btnQuickNextStep.Text = "Hoàn tất & Đã thu tiền ✓";
                    btnQuickNextStep.CommandArgument = "HOAN_TAT";
                    break;
                default:
                    btnQuickNextStep.Visible = false;
                    break;
            }
        }

        // chuyển nhanh trạng thái đơn hàng
        protected void btnQuickNextStep_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedOrderId"] == null) return;

            int orderId = (int)ViewState["SelectedOrderId"];
            var order = donHangDAL.GetById(orderId);
            if (order == null) return;

            string nextStatus = btnQuickNextStep.CommandArgument;
            string nextPayment = (nextStatus == "HOAN_TAT") ? "DaThanhToan" : order.TrangThaiThanhToan;

            if (donHangDAL.UpdateStatus(orderId, nextStatus, nextPayment))
            {
                try
                {
                    var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                    if (order.MaNguoiDung > 0 && nextStatus != order.TrangThaiDonHang)
                    {
                        thongBaoDAL.ThemThongBaoDonHang(order.MaNguoiDung, orderId, nextStatus, order.MaDonHangCode);
                        syncType.GetMethod("NotifyOrderStatusChanged").Invoke(null, new object[] { order.MaNguoiDung, order.MaDonHangCode, nextStatus, null });
                    }
                    else
                    {
                        syncType.GetMethod("NotifyOrdersUpdated").Invoke(null, null);
                    }
                }
                catch { }

                ShowNotifyModal("Cập Nhật Nhanh", "Đã chuyển đơn hàng " + order.MaDonHangCode + " sang bước tiếp theo thành công.");
                pnlOrderDetailModal.Visible = false;
                pnlCancelOrderModal.Visible = false;
                LoadOrders();
            }
            else
            {
                ShowNotifyModal("Cập Nhật Thất Bại", "Không thể cập nhật trạng thái đơn hàng.", true);
            }
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlOrderDetailModal.Visible = false;
            pnlCancelOrderModal.Visible = false;
        }

        // cập nhật trạng thái đơn hàng
        protected void btnSaveStatus_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedOrderId"] != null)
            {
                int orderId = (int)ViewState["SelectedOrderId"];
                var existingOrder = donHangDAL.GetById(orderId);
                if (existingOrder == null) return;

                if (existingOrder.TrangThaiDonHang == "HOAN_TAT" || existingOrder.TrangThaiDonHang == "DA_HUY")
                {
                    ShowNotifyModal("Không Thể Chỉnh Sửa", "Đơn hàng đã ở trạng thái chốt cuối cùng.", true);
                    return;
                }

                string status = ddlUpdateStatus.SelectedValue;
                if (status == "DA_HUY")
                {
                    ShowNotifyModal("Thao Tác Không Hợp Lệ", "Vui lòng sử dụng nút Hủy đơn trên bảng để nhập lý do hủy.", true);
                    return;
                }
                string payment = ddlUpdatePayment.SelectedValue;

                if (status == "HOAN_TAT")
                {
                    payment = "DaThanhToan";
                }

                if (donHangDAL.UpdateStatus(orderId, status, payment))
                {
                    try
                    {
                        var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                        if (existingOrder.MaNguoiDung > 0 && status != existingOrder.TrangThaiDonHang)
                        {
                            thongBaoDAL.ThemThongBaoDonHang(existingOrder.MaNguoiDung, orderId, status, existingOrder.MaDonHangCode);
                            syncType.GetMethod("NotifyOrderStatusChanged").Invoke(null, new object[] { existingOrder.MaNguoiDung, existingOrder.MaDonHangCode, status, null });
                        }
                        else
                        {
                            syncType.GetMethod("NotifyOrdersUpdated").Invoke(null, null);
                        }
                    }
                    catch { }

                    ShowNotifyModal("Cập Nhật Đơn Hàng", "Đã cập nhật trạng thái đơn hàng " + existingOrder.MaDonHangCode + " thành công.");
                    pnlOrderDetailModal.Visible = false;
                    pnlCancelOrderModal.Visible = false;
                    LoadOrders();
                }
                else
                {
                    ShowNotifyModal("Cập Nhật Thất Bại", "Không thể cập nhật trạng thái đơn hàng #" + orderId + ".", true);
                }
            }
        }
    }
}