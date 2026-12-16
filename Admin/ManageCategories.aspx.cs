using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageCategories : Page
    {
        private DanhMucDAL danhMucDAL = new DanhMucDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadCats();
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

        // tải danh sách danh mục
        private void LoadCats()
        {
            gvCategories.DataSource = danhMucDAL.GetAll(false);
            gvCategories.DataBind();
        }

        // mở form thêm danh mục
        protected void btnAddCat_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlCatForm.Visible = true;
            litCatFormTitle.Text = "Thêm Mới Danh Mục";
            hfCatId.Value = "0";
            txtCatName.Text = "";
            txtCatOrder.Text = "1";
            ddlCatStatus.SelectedValue = "true";
            txtCatDesc.Text = "";
        }

        protected void btnCancelCat_Click(object sender, EventArgs e)
        {
            pnlCatForm.Visible = false;
        }

        // sửa hoặc xóa danh mục
        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCat")
            {
                var cat = danhMucDAL.GetById(id);
                if (cat != null)
                {
                    pnlNotifyModal.Visible = false;
                    pnlCatForm.Visible = true;
                    litCatFormTitle.Text = "Chỉnh Sửa Danh Mục #" + cat.MaDanhMuc;
                    hfCatId.Value = cat.MaDanhMuc.ToString();
                    txtCatName.Text = cat.TenDanhMuc;
                    txtCatOrder.Text = cat.ThuTu.ToString();
                    ddlCatStatus.SelectedValue = cat.TrangThai ? "true" : "false";
                    txtCatDesc.Text = cat.MoTa;
                }
            }
            else if (e.CommandName == "DeleteCat")
            {
                try
                {
                    danhMucDAL.Delete(id);
                    ShowNotifyModal("Đã Xóa Danh Mục", "Đã xóa danh mục #" + id + " khỏi hệ thống thành công.");
                    LoadCats();
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Danh Mục", "Không thể xóa danh mục này vì đang chứa các bó hoa trực thuộc.", true);
                }
            }
        }

        // lưu thông tin danh mục
        protected void btnSaveCat_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfCatId.Value);
            string name = txtCatName.Text.Trim();

            if (string.IsNullOrEmpty(name))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng nhập Tên danh mục trước khi lưu.", true);
                return;
            }

            int order = 1;
            int.TryParse(txtCatOrder.Text, out order);

            string slug = name.ToLower().Replace(" ", "-").Replace("'", "").Replace("đ", "d");

            var cat = new DanhMuc
            {
                MaDanhMuc = id,
                TenDanhMuc = name,
                Slug = slug + (id == 0 ? "-" + new Random().Next(10, 99) : ""),
                MoTa = txtCatDesc.Text.Trim(),
                ThuTu = order,
                TrangThai = ddlCatStatus.SelectedValue == "true"
            };

            if (id == 0)
            {
                danhMucDAL.Insert(cat);
                ShowNotifyModal("Thêm Mới Thành Công", "Đã thêm danh mục \"" + name + "\" thành công.");
            }
            else
            {
                danhMucDAL.Update(cat);
                ShowNotifyModal("Cập Nhật Thành Công", "Đã cập nhật danh mục #" + id + " thành công.");
            }

            pnlCatForm.Visible = false;
            LoadCats();
        }
    }
}