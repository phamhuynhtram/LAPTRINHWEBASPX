using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageOrders : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        public DonHang CurrentSelectedOrder { get; set; }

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
        }

        private void ShowNotifyModal(string title, string message, bool isError = false)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
            pnlIconSuccess.Visible = !isError;
            pnlIconError.Visible = isError;
        }

        private void LoadOrders()
        {
            string status = ddlStatusFilter.SelectedValue;
            var orders = donHangDAL.GetAll(status);
            gvOrders.DataSource = orders;
            gvOrders.DataBind();
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlOrderDetailModal.Visible = false;
            LoadOrders();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ViewOrder")
            {
                pnlNotifyModal.Visible = false;
                int orderId = Convert.ToInt32(e.CommandArgument);
                ShowOrderDetail(orderId);
            }
        }

        private void ShowOrderDetail(int orderId)
        {
            CurrentSelectedOrder = donHangDAL.GetById(orderId);
            if (CurrentSelectedOrder != null)
            {
                pnlOrderDetailModal.Visible = true;
                rptModalItems.DataSource = CurrentSelectedOrder.ChiTiet;
                rptModalItems.DataBind();

                ddlUpdateStatus.SelectedValue = CurrentSelectedOrder.TrangThaiDonHang;
                ddlUpdatePayment.SelectedValue = CurrentSelectedOrder.TrangThaiThanhToan;
                ViewState["SelectedOrderId"] = orderId;
            }
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlOrderDetailModal.Visible = false;
        }

        protected void btnSaveStatus_Click(object sender, EventArgs e)
        {
            if (ViewState["SelectedOrderId"] != null)
            {
                int orderId = (int)ViewState["SelectedOrderId"];
                string status = ddlUpdateStatus.SelectedValue;
                string payment = ddlUpdatePayment.SelectedValue;

                if (donHangDAL.UpdateStatus(orderId, status, payment))
                {
                    ShowNotifyModal("Cập Nhật Đơn Hàng", "Đã cập nhật trạng thái đơn hàng #" + orderId + " thành công.");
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