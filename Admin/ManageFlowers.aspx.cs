using System;
using System.IO;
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
            pnlAlert.Visible = false;
            pnlEditFlower.Visible = true;
            litFlowerFormTitle.Text = "Thêm Mới Loài Hoa";
            hfFlowerId.Value = "0";
            hfCurrentFlowerImg.Value = "";
            imgFlowerPreview.ImageUrl = "~/Content/images/rose.jpg";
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
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditFlower")
            {
                var f = loaiHoaDAL.GetById(id);
                if (f != null)
                {
                    pnlAlert.Visible = false;
                    pnlEditFlower.Visible = true;
                    litFlowerFormTitle.Text = "Chỉnh Sửa Loài Hoa #" + f.MaLoaiHoa;
                    hfFlowerId.Value = f.MaLoaiHoa.ToString();
                    hfCurrentFlowerImg.Value = f.HinhAnh;
                    imgFlowerPreview.ImageUrl = string.IsNullOrEmpty(f.HinhAnh) ? "~/Content/images/rose.jpg" : f.HinhAnh;
                    txtFlowerName.Text = f.TenLoaiHoa;
                    txtScientificName.Text = f.TenKhoaHoc;
                    txtColor.Text = f.MauSacChinh;
                    txtFlowerMeaning.Text = f.YNghia;
                    txtFlowerCare.Text = f.HuongDanBaoQuanRieng;
                }
            }
            else if (e.CommandName == "DeleteFlower")
            {
                try
                {
                    bool deleted = loaiHoaDAL.Delete(id);
                    if (deleted)
                    {
                        pnlAlert.Visible = true;
                        pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                        litAlertMsg.Text = "Đã xóa loài hoa #" + id + " thành công!";
                        LoadFlowers();
                    }
                    else
                    {
                        pnlAlert.Visible = true;
                        pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                        litAlertMsg.Text = "Không thể xóa loài hoa #" + id + " vì đang được gắn trong danh sách bó hoa!";
                    }
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa loài hoa này vì đang có dữ liệu bài viết liên quan!";
                }
            }
        }

        protected void btnSaveFlower_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfFlowerId.Value);
            string name = txtFlowerName.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(txtFlowerMeaning.Text.Trim()))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Tên loài hoa và Ý nghĩa biểu tượng!";
                return;
            }

            string imagePath = hfCurrentFlowerImg.Value;

            if (fuFlowerImage.HasFile)
            {
                string ext = Path.GetExtension(fuFlowerImage.FileName).ToLower();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp" && ext != ".gif")
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Chỉ chấp nhận tệp ảnh định dạng JPG, PNG, WEBP hoặc GIF!";
                    return;
                }

                string folderVirtualPath = "~/Content/images/flowers/";
                string folderPhysicalPath = Server.MapPath(folderVirtualPath);
                if (!Directory.Exists(folderPhysicalPath))
                {
                    Directory.CreateDirectory(folderPhysicalPath);
                }

                string fileName = "loaihoa_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + ext;
                fuFlowerImage.SaveAs(Path.Combine(folderPhysicalPath, fileName));
                imagePath = "/Content/images/flowers/" + fileName;
            }
            else if (id == 0 && string.IsNullOrEmpty(imagePath))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng chọn hình ảnh từ máy tính cho loài hoa mới!";
                return;
            }

            var f = new LoaiHoa
            {
                MaLoaiHoa = id,
                TenLoaiHoa = name,
                TenKhoaHoc = txtScientificName.Text.Trim(),
                MauSacChinh = txtColor.Text.Trim(),
                YNghia = txtFlowerMeaning.Text.Trim(),
                HuongDanBaoQuanRieng = txtFlowerCare.Text.Trim(),
                HinhAnh = imagePath
            };

            if (id == 0)
            {
                loaiHoaDAL.Insert(f);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Thêm loài hoa mới và lưu ảnh thành công!";
            }
            else
            {
                loaiHoaDAL.Update(f);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Cập nhật loài hoa #" + id + " thành công!";
            }

            pnlEditFlower.Visible = false;
            LoadFlowers();
        }
    }
}