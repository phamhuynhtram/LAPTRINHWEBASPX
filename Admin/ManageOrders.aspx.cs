using System;
using System.Collections.Generic;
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
            LoadOrders();
        }

        // xem chi tiết đơn hàng
        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                pnlNotifyModal.Visible = false;
                int orderId = Convert.ToInt32(e.CommandArgument);
                ShowOrderDetail(orderId);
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

            ddlUpdateStatus.SelectedValue = curStatus;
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
                    if (order.MaNguoiDung > 0 && nextStatus != order.TrangThaiDonHang)
                    {
                        thongBaoDAL.ThemThongBaoDonHang(order.MaNguoiDung, orderId, nextStatus, order.MaDonHangCode);
                        System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyOrderStatusChanged").Invoke(null, new object[] { order.MaNguoiDung, order.MaDonHangCode, nextStatus, null });
                    }
                }
                catch { }

                ShowNotifyModal("Cập Nhật Nhanh", "Đã chuyển đơn hàng " + order.MaDonHangCode + " sang bước tiếp theo thành công.");
                pnlOrderDetailModal.Visible = false;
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
                string payment = ddlUpdatePayment.SelectedValue;

                if (status == "HOAN_TAT")
                {
                    payment = "DaThanhToan";
                }

                if (donHangDAL.UpdateStatus(orderId, status, payment))
                {
                    try
                    {
                        if (existingOrder.MaNguoiDung > 0 && status != existingOrder.TrangThaiDonHang)
                        {
                            thongBaoDAL.ThemThongBaoDonHang(existingOrder.MaNguoiDung, orderId, status, existingOrder.MaDonHangCode);
                            System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyOrderStatusChanged").Invoke(null, new object[] { existingOrder.MaNguoiDung, existingOrder.MaDonHangCode, status, null });
                        }
                    }
                    catch { }

                    ShowNotifyModal("Cập Nhật Đơn Hàng", "Đã cập nhật trạng thái đơn hàng " + existingOrder.MaDonHangCode + " thành công.");
                    pnlOrderDetailModal.Visible = false;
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