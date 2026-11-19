using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageBouquets : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();
        private DanhMucDAL danhMucDAL = new DanhMucDAL();
        private LoaiHoaDAL loaiHoaDAL = new LoaiHoaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategoriesDropdown();
                LoadBouquets();
                LoadFlowerOptions();
            }
        }

        private void LoadCategoriesDropdown()
        {
            var cats = danhMucDAL.GetAll(false);
            ddlCategory.DataSource = cats;
            ddlCategory.DataTextField = "TenDanhMuc";
            ddlCategory.DataValueField = "MaDanhMuc";
            ddlCategory.DataBind();
        }

        private void LoadBouquets()
        {
            var list = boHoaDAL.GetAll();
            gvBouquets.DataSource = list;
            gvBouquets.DataBind();
        }

        private void LoadFlowerOptions()
        {
            var flowers = loaiHoaDAL.GetAll();
            rptFlowerOptions.DataSource = flowers;
            rptFlowerOptions.DataBind();
        }

        protected void btnShowAddModal_Click(object sender, EventArgs e)
        {
            pnlEditForm.Visible = true;
            litFormTitle.Text = "Thêm Mới Bó Hoa";
            hfEditId.Value = "0";
            txtName.Text = "";
            txtPrice.Text = "";
            txtDiscountPrice.Text = "";
            txtShortDesc.Text = "";
            txtFullDesc.Text = "";
            txtPoeticMeaning.Text = "";
            txtOccasions.Text = "";
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            pnlEditForm.Visible = false;
        }

        protected void gvBouquets_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditItem")
            {
                var b = boHoaDAL.GetById(id);
                if (b != null)
                {
                    pnlEditForm.Visible = true;
                    litFormTitle.Text = "Chỉnh Sửa Bó Hoa #" + b.MaBoHoa;
                    hfEditId.Value = b.MaBoHoa.ToString();
                    txtName.Text = b.TenBoHoa;
                    ddlCategory.SelectedValue = b.MaDanhMuc.ToString();
                    ddlBadge.SelectedValue = b.Nhan ?? "";
                    txtPrice.Text = ((int)b.GiaGoc).ToString();
                    txtDiscountPrice.Text = b.GiaKhuyenMai.HasValue ? ((int)b.GiaKhuyenMai.Value).ToString() : "";
                    txtDimensions.Text = b.KichThuoc;
                    txtImage.Text = b.HinhAnhChinh;
                    txtOccasions.Text = b.DipPhuHop;
                    txtShortDesc.Text = b.MoTaNgan;
                    txtPoeticMeaning.Text = b.YNghiaTongThe;
                    txtFullDesc.Text = b.MoTaChiTiet;
                    txtCareGuide.Text = b.HuongDanBaoQuan;
                }
            }
            else if (e.CommandName == "DeleteItem")
            {
                boHoaDAL.DeleteSoft(id);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Đã xóa mềm bó hoa #" + id + " thành công!";
                LoadBouquets();
            }
        }

        protected void btnSaveBouquet_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);

            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(txtPrice.Text))
            {
                return;
            }

            decimal price = Convert.ToDecimal(txtPrice.Text);
            decimal? discount = string.IsNullOrEmpty(txtDiscountPrice.Text) ? (decimal?)null : Convert.ToDecimal(txtDiscountPrice.Text);

            string slug = name.ToLower()
                .Replace(" ", "-")
                .Replace("'", "")
                .Replace("đ", "d");

            var b = new BoHoa
            {
                MaBoHoa = id,
                TenBoHoa = name,
                Slug = slug + (id == 0 ? "-" + new Random().Next(100, 999) : ""),
                MaDanhMuc = Convert.ToInt32(ddlCategory.SelectedValue),
                GiaGoc = price,
                GiaKhuyenMai = discount,
                HinhAnhChinh = txtImage.Text.Trim(),
                Nhan = ddlBadge.SelectedValue,
                KichThuoc = txtDimensions.Text.Trim(),
                DipPhuHop = txtOccasions.Text.Trim(),
                MoTaNgan = txtShortDesc.Text.Trim(),
                YNghiaTongThe = txtPoeticMeaning.Text.Trim(),
                MoTaChiTiet = txtFullDesc.Text.Trim(),
                HuongDanBaoQuan = txtCareGuide.Text.Trim(),
                SoLuongTon = 50
            };

            // Lấy danh sách loài hoa cấu thành N-N từ Form POST
            var flowerStems = new Dictionary<int, int>();
            string chkFlowers = Request.Form["chkFlower"];
            if (!string.IsNullOrEmpty(chkFlowers))
            {
                string[] flowerIds = chkFlowers.Split(',');
                foreach (var fIdStr in flowerIds)
                {
                    int fId;
                    if (int.TryParse(fIdStr.Trim(), out fId))
                    {
                        string stemVal = Request.Form["txtStem_" + fId];
                        int stems = 5;
                        int.TryParse(stemVal, out stems);
                        flowerStems[fId] = stems;
                    }
                }
            }

            if (id == 0)
            {
                boHoaDAL.Insert(b, flowerStems);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Đã thêm mới bó hoa thành công!";
            }
            else
            {
                boHoaDAL.Update(b, flowerStems);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Đã cập nhật bó hoa #" + id + " thành công!";
            }

            pnlEditForm.Visible = false;
            LoadBouquets();
        }
    }
}
