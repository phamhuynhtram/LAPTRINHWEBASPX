using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadCategoriesDropdown();
                LoadBouquets();
                LoadFlowerOptions();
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
        private void LoadCategoriesDropdown()
        {
            var cats = danhMucDAL.GetAll(false);
            ddlCategory.DataSource = cats;
            ddlCategory.DataTextField = "TenDanhMuc";
            ddlCategory.DataValueField = "MaDanhMuc";
            ddlCategory.DataBind();
        }

        // tải danh sách bó hoa
        private void LoadBouquets()
        {
            var list = boHoaDAL.GetAll().OrderBy(b => b.MaBoHoa).ToList();
            gvBouquets.DataSource = list;
            gvBouquets.DataBind();
        }

        // tải danh sách loài hoa
        private void LoadFlowerOptions(List<LoaiHoa> selectedFlowers = null)
        {
            var flowers = loaiHoaDAL.GetAll();
            var selectedMap = new Dictionary<int, int>();

            if (selectedFlowers != null)
            {
                foreach (var item in selectedFlowers)
                {
                    selectedMap[item.MaLoaiHoa] = item.SoLuongCanh;
                }
            }

            var optionList = flowers.Select(f => new
            {
                MaLoaiHoa = f.MaLoaiHoa,
                TenLoaiHoa = f.TenLoaiHoa,
                IsSelected = selectedMap.ContainsKey(f.MaLoaiHoa),
                SoLuongCanh = selectedMap.ContainsKey(f.MaLoaiHoa) ? selectedMap[f.MaLoaiHoa] : 5
            }).ToList();

            rptFlowerOptions.DataSource = optionList;
            rptFlowerOptions.DataBind();
        }

        // mở form thêm bó hoa
        protected void btnShowAddModal_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            pnlEditForm.Visible = true;
            litFormTitle.Text = "Thêm Mới Bó Hoa";
            hfEditId.Value = "0";
            hfCurrentImage.Value = "";
            imgPreview.ImageUrl = "~/Content/images/rose.jpg";
            txtName.Text = "";
            txtPrice.Text = "";
            txtDiscountPrice.Text = "";
            txtDimensions.Text = "";
            txtShortDesc.Text = "";
            txtFullDesc.Text = "";
            txtPoeticMeaning.Text = "";
            txtCareGuide.Text = "";
            txtOccasions.Text = "";
            ddlBadge.SelectedValue = "";
            LoadFlowerOptions();
        }

        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            pnlEditForm.Visible = false;
        }

        // sửa hoặc xóa bó hoa
        protected void gvBouquets_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditItem")
            {
                var b = boHoaDAL.GetById(id);
                if (b != null)
                {
                    pnlNotifyModal.Visible = false;
                    pnlEditForm.Visible = true;
                    litFormTitle.Text = "Chỉnh Sửa Bó Hoa #" + b.MaBoHoa;
                    hfEditId.Value = b.MaBoHoa.ToString();
                    hfCurrentImage.Value = b.HinhAnhChinh;
                    imgPreview.ImageUrl = string.IsNullOrEmpty(b.HinhAnhChinh) ? "~/Content/images/rose.jpg" : b.HinhAnhChinh;
                    txtName.Text = b.TenBoHoa;
                    ddlCategory.SelectedValue = b.MaDanhMuc.ToString();
                    ddlBadge.SelectedValue = b.Nhan ?? "";
                    txtPrice.Text = ((int)b.GiaGoc).ToString();
                    txtDiscountPrice.Text = b.GiaKhuyenMai.HasValue ? ((int)b.GiaKhuyenMai.Value).ToString() : "";
                    txtDimensions.Text = b.KichThuoc;
                    txtOccasions.Text = b.DipPhuHop;
                    txtShortDesc.Text = b.MoTaNgan;
                    txtPoeticMeaning.Text = b.YNghiaTongThe;
                    txtFullDesc.Text = b.MoTaChiTiet;
                    txtCareGuide.Text = b.HuongDanBaoQuan;

                    LoadFlowerOptions(b.DanhSachLoaiHoa);
                }
            }
            else if (e.CommandName == "DeleteItem")
            {
                boHoaDAL.DeleteSoft(id);
                try
                {
                    System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyCatalogUpdated").Invoke(null, null);
                }
                catch { }
                ShowNotifyModal("Đã Xóa Bó Hoa", "Đã xóa mềm bó hoa #" + id + " khỏi danh sách trưng bày thành công.");
                LoadBouquets();
            }
        }

        // lưu thông tin bó hoa
        protected void btnSaveBouquet_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfEditId.Value);

            string name = txtName.Text.Trim();
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(txtPrice.Text))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng nhập đầy đủ Tên bó hoa và Giá gốc trước khi lưu.", true);
                return;
            }

            string imagePath = hfCurrentImage.Value;

            if (fuImage.HasFile)
            {
                string ext = Path.GetExtension(fuImage.FileName).ToLower();
                if (ext != ".jpg" && ext != ".jpeg" && ext != ".png" && ext != ".webp" && ext != ".gif")
                {
                    ShowNotifyModal("Định Dạng Ảnh Không Hợp Lệ", "Chỉ chấp nhận tệp ảnh định dạng JPG, PNG, WEBP hoặc GIF.", true);
                    return;
                }

                string folderVirtualPath = "~/Content/images/products/";
                string folderPhysicalPath = Server.MapPath(folderVirtualPath);
                if (!Directory.Exists(folderPhysicalPath))
                {
                    Directory.CreateDirectory(folderPhysicalPath);
                }

                string fileName = "bohoa_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + ext;
                fuImage.SaveAs(Path.Combine(folderPhysicalPath, fileName));
                imagePath = "/Content/images/products/" + fileName;
            }
            else if (id == 0 && string.IsNullOrEmpty(imagePath))
            {
                ShowNotifyModal("Chưa Chọn Hình Ảnh", "Vui lòng chọn hình ảnh từ máy tính cho bó hoa mới.", true);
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
                HinhAnhChinh = imagePath,
                Nhan = ddlBadge.SelectedValue,
                KichThuoc = txtDimensions.Text.Trim(),
                DipPhuHop = txtOccasions.Text.Trim(),
                MoTaNgan = txtShortDesc.Text.Trim(),
                YNghiaTongThe = txtPoeticMeaning.Text.Trim(),
                MoTaChiTiet = txtFullDesc.Text.Trim(),
                HuongDanBaoQuan = txtCareGuide.Text.Trim(),
                SoLuongTon = 50
            };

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
                ShowNotifyModal("Thêm Mới Thành Công", "Đã thêm mới bó hoa \"" + name + "\" và lưu thông tin thành công.");
            }
            else
            {
                boHoaDAL.Update(b, flowerStems);
                ShowNotifyModal("Cập Nhật Thành Công", "Đã cập nhật thông tin bó hoa #" + id + " thành công.");
            }

            try
            {
                System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyCatalogUpdated").Invoke(null, null);
            }
            catch { }
            pnlEditForm.Visible = false;
            LoadBouquets();
        }
    }
}