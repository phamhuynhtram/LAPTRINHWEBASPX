using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageVouchers : Page
    {
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadVouchers();
            }
        }

        private void LoadVouchers()
        {
            gvVouchers.DataSource = maGiamGiaDAL.GetAll();
            gvVouchers.DataBind();
        }

        protected void btnShowAddVoucher_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            pnlVoucherForm.Visible = true;
            litVoucherFormTitle.Text = "Thêm Mới Mã Giảm Giá";
            hfVoucherId.Value = "0";
            txtCode.Text = "";
            txtPercent.Text = "10";
            txtQuantity.Text = "50";
            txtMaxDiscount.Text = "50000";
            txtMinOrder.Text = "300000";
            txtStartDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtEndDate.Text = DateTime.Now.AddMonths(1).ToString("yyyy-MM-dd");
            ddlStatus.SelectedValue = "true";
            txtDesc.Text = "";
        }

        protected void btnCancelVoucher_Click(object sender, EventArgs e)
        {
            pnlVoucherForm.Visible = false;
        }

        protected void gvVouchers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditVoucher")
            {
                var v = maGiamGiaDAL.GetById(id);
                if (v != null)
                {
                    pnlAlert.Visible = false;
                    pnlVoucherForm.Visible = true;
                    litVoucherFormTitle.Text = "Chỉnh Sửa Mã Giảm Giá #" + v.Code;
                    hfVoucherId.Value = v.MaGiamGiaId.ToString();
                    txtCode.Text = v.Code;
                    txtPercent.Text = v.PhanTramGiam.ToString();
                    txtQuantity.Text = v.SoLuong.ToString();
                    txtMaxDiscount.Text = Convert.ToInt64(v.SoTienGiamToiDa).ToString();
                    txtMinOrder.Text = Convert.ToInt64(v.DonHangToiThieu).ToString();
                    txtStartDate.Text = v.NgayBatDau.ToString("yyyy-MM-dd");
                    txtEndDate.Text = v.NgayKetThuc.ToString("yyyy-MM-dd");
                    ddlStatus.SelectedValue = v.TrangThai ? "true" : "false";
                    txtDesc.Text = v.MoTa;
                }
            }
            else if (e.CommandName == "DeleteVoucher")
            {
                try
                {
                    maGiamGiaDAL.Delete(id);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa mã giảm giá thành công!";
                    LoadVouchers();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa mã giảm giá này vì đã được áp dụng cho đơn hàng!";
                }
            }
        }

        protected void btnSaveVoucher_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfVoucherId.Value);
            string code = txtCode.Text.Trim().ToUpper();

            if (string.IsNullOrEmpty(code) || string.IsNullOrEmpty(txtDesc.Text.Trim()))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Mã CODE và Mô tả ưu đãi!";
                return;
            }

            DateTime startDate, endDate;
            if (!DateTime.TryParse(txtStartDate.Text, out startDate) || !DateTime.TryParse(txtEndDate.Text, out endDate))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng chọn ngày bắt đầu và ngày kết thúc hợp lệ!";
                return;
            }

            if (endDate < startDate)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Ngày kết thúc phải lớn hơn hoặc bằng ngày bắt đầu!";
                return;
            }

            int percent = 0, quantity = 1;
            decimal maxDiscount = 0, minOrder = 0;
            int.TryParse(txtPercent.Text, out percent);
            int.TryParse(txtQuantity.Text, out quantity);
            decimal.TryParse(txtMaxDiscount.Text, out maxDiscount);
            decimal.TryParse(txtMinOrder.Text, out minOrder);

            var v = new MaGiamGia
            {
                MaGiamGiaId = id,
                Code = code,
                MoTa = txtDesc.Text.Trim(),
                PhanTramGiam = percent,
                SoTienGiamToiDa = maxDiscount,
                DonHangToiThieu = minOrder,
                SoLuong = quantity,
                NgayBatDau = startDate,
                NgayKetThuc = endDate.Date.AddHours(23).AddMinutes(59).AddSeconds(59),
                TrangThai = ddlStatus.SelectedValue == "true"
            };

            try
            {
                if (id == 0)
                {
                    maGiamGiaDAL.Insert(v);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Thêm mã giảm giá " + code + " thành công!";
                }
                else
                {
                    maGiamGiaDAL.Update(v);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Cập nhật mã giảm giá " + code + " thành công!";
                }

                pnlVoucherForm.Visible = false;
                LoadVouchers();
            }
            catch
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Mã CODE này đã tồn tại trong hệ thống, vui lòng nhập mã khác!";
            }
        }
    }
}