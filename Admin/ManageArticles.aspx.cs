using System;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageArticles : Page
    {
        private BaiVietDAL baiVietDAL = new BaiVietDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFlowers();
                LoadArticles();
            }
        }

        private void LoadFlowers()
        {
            ddlFlower.DataSource = baiVietDAL.GetAllFlowers();
            ddlFlower.DataTextField = "TenLoaiHoa";
            ddlFlower.DataValueField = "MaLoaiHoa";
            ddlFlower.DataBind();
            ddlFlower.Items.Insert(0, new ListItem("-- Mẹo chung cho tất cả loài hoa --", "0"));
        }

        private void LoadArticles()
        {
            gvArticles.DataSource = baiVietDAL.GetAll();
            gvArticles.DataBind();
        }

        protected void btnShowAddArticle_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            pnlArticleForm.Visible = true;
            litArticleFormTitle.Text = "Thêm Mới Bài Viết Cẩm Nang";
            hfArticleId.Value = "0";
            hfOldImage.Value = "/Content/images/article-default.jpg";
            txtTitle.Text = "";
            ddlFlower.SelectedValue = "0";
            txtSummary.Text = "";
            txtContent.Text = "";
            imgPreview.Src = "https://placehold.co/120x80?text=Xem+truoc";
        }

        protected void btnCancelArticle_Click(object sender, EventArgs e)
        {
            pnlArticleForm.Visible = false;
        }

        protected void gvArticles_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditArticle")
            {
                var bv = baiVietDAL.GetById(id);
                if (bv != null)
                {
                    pnlAlert.Visible = false;
                    pnlArticleForm.Visible = true;
                    litArticleFormTitle.Text = "Chỉnh Sửa Bài Viết #" + bv.MaBaiViet;
                    hfArticleId.Value = bv.MaBaiViet.ToString();
                    hfOldImage.Value = bv.HinhAnh;
                    txtTitle.Text = bv.TieuDe;
                    ddlFlower.SelectedValue = bv.MaLoaiHoa.HasValue ? bv.MaLoaiHoa.Value.ToString() : "0";
                    txtSummary.Text = bv.TomTat;
                    txtContent.Text = bv.NoiDung;
                    imgPreview.Src = ResolveUrl("~" + bv.HinhAnh);
                }
            }
            else if (e.CommandName == "DeleteArticle")
            {
                try
                {
                    baiVietDAL.Delete(id);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa bài viết #" + id + " thành công!";
                    LoadArticles();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa bài viết này!";
                }
            }
        }

        protected void btnSaveArticle_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfArticleId.Value);
            string title = txtTitle.Text.Trim();
            string summary = txtSummary.Text.Trim();
            string content = txtContent.Text.Trim();

            if (string.IsNullOrEmpty(title) || string.IsNullOrEmpty(summary) || string.IsNullOrEmpty(content))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Tiêu đề, Tóm tắt và Nội dung bài viết!";
                return;
            }

            string imagePath = hfOldImage.Value;
            if (fuArticleImage.HasFile)
            {
                string ext = Path.GetExtension(fuArticleImage.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".webp")
                {
                    string folderPath = Server.MapPath("~/Content/images/articles/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }
                    string fileName = "bv_" + DateTime.Now.Ticks + ext;
                    fuArticleImage.SaveAs(Path.Combine(folderPath, fileName));
                    imagePath = "/Content/images/articles/" + fileName;
                }
                else
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Chỉ chấp nhận file ảnh định dạng .jpg, .jpeg, .png, .webp!";
                    return;
                }
            }

            int flowerId = Convert.ToInt32(ddlFlower.SelectedValue);
            string slug = GenerateSlug(title) + (id == 0 ? "-" + new Random().Next(100, 999) : "");

            var bv = new BaiViet
            {
                MaBaiViet = id,
                TieuDe = title,
                Slug = slug,
                MaLoaiHoa = flowerId > 0 ? (int?)flowerId : null,
                TomTat = summary,
                NoiDung = content,
                HinhAnh = string.IsNullOrEmpty(imagePath) ? "/Content/images/article-default.jpg" : imagePath
            };

            if (id == 0)
            {
                baiVietDAL.Insert(bv);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Đăng bài viết cẩm nang mới thành công!";
            }
            else
            {
                baiVietDAL.Update(bv);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Cập nhật bài viết #" + id + " thành công!";
            }

            pnlArticleForm.Visible = false;
            LoadArticles();
        }

        private string GenerateSlug(string text)
        {
            string normalized = text.Normalize(NormalizationForm.FormD);
            StringBuilder sb = new StringBuilder();
            foreach (char c in normalized)
            {
                if (System.Globalization.CharUnicodeInfo.GetUnicodeCategory(c) != System.Globalization.UnicodeCategory.NonSpacingMark)
                {
                    sb.Append(c);
                }
            }
            string clean = sb.ToString().Normalize(NormalizationForm.FormC).ToLower();
            clean = clean.Replace("đ", "d");
            clean = Regex.Replace(clean, @"[^a-z0-9\s-]", "");
            clean = Regex.Replace(clean, @"\s+", "-").Trim('-');
            return clean;
        }
    }
}