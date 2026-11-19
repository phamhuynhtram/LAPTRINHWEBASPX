using System;
using System.Web.UI;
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
            pnlCatForm.Visible = true;
        }

        protected void btnSaveCat_Click(object sender, EventArgs e)
        {
            string name = txtCatName.Text.Trim();
            if (string.IsNullOrEmpty(name)) return;

            string slug = name.ToLower().Replace(" ", "-").Replace("đ", "d");
            var cat = new DanhMuc
            {
                TenDanhMuc = name,
                Slug = slug + "-" + new Random().Next(10, 99),
                MoTa = txtCatDesc.Text.Trim(),
                ThuTu = 1,
                TrangThai = true
            };

            danhMucDAL.Insert(cat);
            pnlAlert.Visible = true;
            litAlertMsg.Text = "Thêm danh mục mới thành công!";
            pnlCatForm.Visible = false;
            LoadCats();
        }
    }
}
