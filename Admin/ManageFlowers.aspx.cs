using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageFlowers : Page
    {
        private LoaiHoaDAL loaiHoaDAL = new LoaiHoaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFlowers();
            }
        }

        private void LoadFlowers()
        {
            gvFlowers.DataSource = loaiHoaDAL.GetAll();
            gvFlowers.DataBind();
        }

        protected void btnShowAddFlower_Click(object sender, EventArgs e)
        {
            pnlEditFlower.Visible = true;
            litFlowerFormTitle.Text = "Thêm Mới Loài Hoa";
            hfFlowerId.Value = "0";
            txtFlowerName.Text = "";
            txtScientificName.Text = "";
            txtColor.Text = "";
            txtFlowerMeaning.Text = "";
            txtFlowerCare.Text = "";
        }

        protected void btnCancelFlower_Click(object sender, EventArgs e)
        {
            pnlEditFlower.Visible = false;
        }

        protected void gvFlowers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "EditFlower")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                var f = loaiHoaDAL.GetById(id);
                if (f != null)
                {
                    pnlEditFlower.Visible = true;
                    litFlowerFormTitle.Text = "Chỉnh Sửa Loài Hoa #" + f.MaLoaiHoa;
                    hfFlowerId.Value = f.MaLoaiHoa.ToString();
                    txtFlowerName.Text = f.TenLoaiHoa;
                    txtScientificName.Text = f.TenKhoaHoc;
                    txtColor.Text = f.MauSacChinh;
                    txtFlowerMeaning.Text = f.YNghia;
                    txtFlowerCare.Text = f.HuongDanBaoQuanRieng;
                    txtFlowerImg.Text = f.HinhAnh;
                }
            }
        }

        protected void btnSaveFlower_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfFlowerId.Value);
            string name = txtFlowerName.Text.Trim();
            if (string.IsNullOrEmpty(name)) return;

            var f = new LoaiHoa
            {
                MaLoaiHoa = id,
                TenLoaiHoa = name,
                TenKhoaHoc = txtScientificName.Text.Trim(),
                MauSacChinh = txtColor.Text.Trim(),
                YNghia = txtFlowerMeaning.Text.Trim(),
                HuongDanBaoQuanRieng = txtFlowerCare.Text.Trim(),
                HinhAnh = txtFlowerImg.Text.Trim()
            };

            if (id == 0)
            {
                loaiHoaDAL.Insert(f);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Thêm loài hoa mới thành công!";
            }
            else
            {
                loaiHoaDAL.Update(f);
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Cập nhật loài hoa thành công!";
            }

            pnlEditFlower.Visible = false;
            LoadFlowers();
        }
    }
}
