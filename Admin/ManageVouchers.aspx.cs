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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadVouchers();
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

        // tải danh sách mã giảm giá
        private void LoadVouchers()
        {
            gvVouchers.DataSource = maGiamGiaDAL.GetAll();
            gvVouchers.DataBind();
        }

        // mở form thêm mã giảm giá
        protected void btnShowAddVoucher_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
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

        // sửa hoặc xóa mã giảm giá
        protected void gvVouchers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditVoucher")
            {
                var v = maGiamGiaDAL.GetById(id);
                if (v != null)
                {
                    pnlNotifyModal.Visible = false;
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
                    ShowNotifyModal("Đã Xóa Mã Giảm Giá", "Đã xóa mã giảm giá #" + id + " khỏi hệ thống thành công.");
                    LoadVouchers();
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Mã Giảm Giá", "Không thể xóa mã giảm giá này vì đã được áp dụng cho đơn hàng.", true);
                }
            }
        }

        // lưu thông tin mã giảm giá
        protected void btnSaveVoucher_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfVoucherId.Value);
            string code = txtCode.Text.Trim().ToUpper();

            if (string.IsNullOrEmpty(code) || string.IsNullOrEmpty(txtDesc.Text.Trim()))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng nhập đầy đủ Mã CODE và Mô tả ưu đãi trước khi lưu.", true);
                return;
            }

            DateTime startDate, endDate;
            if (!DateTime.TryParse(txtStartDate.Text, out startDate) || !DateTime.TryParse(txtEndDate.Text, out endDate))
            {
                ShowNotifyModal("Ngày Không Hợp Lệ", "Vui lòng chọn ngày bắt đầu và ngày kết thúc hợp lệ.", true);
                return;
            }

            if (endDate < startDate)
            {
                ShowNotifyModal("Thời Gian Không Hợp Lệ", "Ngày kết thúc phải lớn hơn hoặc bằng ngày bắt đầu.", true);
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
                    ShowNotifyModal("Thêm Mới Thành Công", "Đã thêm mã giảm giá \"" + code + "\" thành công.");
                }
                else
                {
                    maGiamGiaDAL.Update(v);
                    ShowNotifyModal("Cập Nhật Thành Công", "Đã cập nhật mã giảm giá \"" + code + "\" thành công.");
                }

                pnlVoucherForm.Visible = false;
                LoadVouchers();
            }
            catch
            {
                ShowNotifyModal("Mã CODE Đã Tồn Tại", "Mã CODE \"" + code + "\" đã tồn tại trong hệ thống, vui lòng nhập mã khác.", true);
            }
        }
    }
}