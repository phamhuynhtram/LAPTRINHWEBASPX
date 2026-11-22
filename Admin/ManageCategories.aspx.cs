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
            if (!IsPostBack)
            {
                LoadCats();
            }
        }

        private void LoadCats()
        {
            gvCategories.DataSource = danhMucDAL.GetAll(false);
            gvCategories.DataBind();
        }

        protected void btnAddCat_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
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

        protected void gvCategories_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditCat")
            {
                var cat = danhMucDAL.GetById(id);
                if (cat != null)
                {
                    pnlAlert.Visible = false;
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
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa danh mục #" + id + " thành công!";
                    LoadCats();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa danh mục này vì đang chứa các bó hoa!";
                }
            }
        }

        protected void btnSaveCat_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfCatId.Value);
            string name = txtCatName.Text.Trim();

            if (string.IsNullOrEmpty(name))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập Tên danh mục!";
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
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Thêm danh mục mới thành công!";
            }
            else
            {
                danhMucDAL.Update(cat);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Cập nhật danh mục #" + id + " thành công!";
            }

            pnlCatForm.Visible = false;
            LoadCats();
        }
    }
}