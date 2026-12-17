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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadFlowers();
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

        // tải danh sách loài hoa
        private void LoadFlowers()
        {
            gvFlowers.DataSource = loaiHoaDAL.GetAll();
            gvFlowers.DataBind();
        }

        // mở form thêm loài hoa
        protected void btnShowAddFlower_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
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

        // sửa hoặc xóa loài hoa
        protected void gvFlowers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditFlower")
            {
                var f = loaiHoaDAL.GetById(id);
                if (f != null)
                {
                    pnlNotifyModal.Visible = false;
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
                        try
                        {
                            System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyCatalogUpdated").Invoke(null, null);
                        }
                        catch { }
                        ShowNotifyModal("Đã Xóa Loài Hoa", "Đã xóa loài hoa #" + id + " khỏi hệ thống thành công.");
                        LoadFlowers();
                    }
                    else
                    {
                        ShowNotifyModal("Không Thể Xóa Loài Hoa", "Không thể xóa loài hoa #" + id + " vì đang được gắn trong danh sách bó hoa.", true);
                    }
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Loài Hoa", "Không thể xóa loài hoa này vì đang có dữ liệu bài viết liên quan.", true);
                }
            }
        }

        // lưu thông tin loài hoa
        protected void btnSaveFlower_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfFlowerId.Value);
            string name = txtFlowerName.Text.Trim();

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(txtFlowerMeaning.Text.Trim()))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng nhập đầy đủ Tên loài hoa và Ý nghĩa biểu tượng trước khi lưu.", true);
                return;
            }

            string imagePath = hfCurrentFlowerImg.Value;

            if (fuFlowerImage.HasFile)
            {
                string ext = Path.GetExtension(fuFlowerImage.FileName).ToLower();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp" && ext != ".gif")
                {
                    ShowNotifyModal("Định Dạng Ảnh Không Hợp Lệ", "Chỉ chấp nhận tệp ảnh định dạng JPG, PNG, WEBP hoặc GIF.", true);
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
                ShowNotifyModal("Chưa Chọn Hình Ảnh", "Vui lòng chọn hình ảnh từ máy tính cho loài hoa mới.", true);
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
                ShowNotifyModal("Thêm Mới Thành Công", "Đã thêm loài hoa \"" + name + "\" thành công.");
            }
            else
            {
                loaiHoaDAL.Update(f);
                ShowNotifyModal("Cập Nhật Thành Công", "Đã cập nhật thông tin loài hoa #" + id + " thành công.");
            }

            try
            {
                System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyCatalogUpdated").Invoke(null, null);
            }
            catch { }

            pnlEditFlower.Visible = false;
            LoadFlowers();
        }
    }
}