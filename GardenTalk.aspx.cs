using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class GardenTalk : Page
    {
        private GocTroChuyenDAL dal = new GocTroChuyenDAL();

        private NguoiDung GetCurrentUser()
        {
            return (Session["User"] as NguoiDung) ?? (Session["NguoiDung"] as NguoiDung);
        }

        private int GetCurrentUserId()
        {
            var u = GetCurrentUser();
            if (u != null && u.MaNguoiDung > 0) return u.MaNguoiDung;
            if (Session["UserId"] != null)
            {
                int id;
                if (int.TryParse(Session["UserId"].ToString(), out id) && id > 0) return id;
            }
            return 0;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            if (!IsPostBack)
            {
                var user = GetCurrentUser();
                if (user != null)
                {
                    txtAuthorName.Text = user.HoTen;
                }
                LoadStories();
            }
        }

        // tải danh sách câu chuyện đã duyệt
        private void LoadStories()
        {
            try
            {
                List<BaiDang> list = dal.GetAllApproved(GetCurrentUserId());
                rptStories.DataSource = list;
                rptStories.DataBind();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Loi load stories: " + ex.Message);
            }
        }

        private string GetRandomProjectImage()
        {
            try
            {
                string folderPath = Server.MapPath("~/Content/images");
                if (Directory.Exists(folderPath))
                {
                    string[] allowedExt = { ".jpg", ".jpeg", ".png", ".webp" };
                    var files = Directory.GetFiles(folderPath)
                        .Where(f => allowedExt.Contains(Path.GetExtension(f).ToLower()))
                        .ToList();

                    if (files.Count > 0)
                    {
                        Random rnd = new Random();
                        string chosenFile = Path.GetFileName(files[rnd.Next(files.Count)]);
                        return "~/Content/images/" + chosenFile;
                    }
                }
            }
            catch { }

            return "~/Content/images/hoa3.jpg";
        }

        // gửi câu chuyện lên cộng đồng
        protected void btnSubmitStory_Click(object sender, EventArgs e)
        {
            string author = txtAuthorName.Text.Trim();
            string title = txtStoryTitle.Text.Trim();
            string content = txtStoryContent.Text.Trim();

            if (string.IsNullOrEmpty(author) || string.IsNullOrEmpty(title) || string.IsNullOrEmpty(content))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "haute-notice haute-notice-error";
                litAlert.Text = "Vui lòng nhập đầy đủ họ tên, tiêu đề và nội dung câu chuyện.";
                return;
            }

            string image = "";
            if (fuStoryImage != null && fuStoryImage.HasFile)
            {
                string ext = Path.GetExtension(fuStoryImage.FileName).ToLower();
                string[] allowedExt = { ".jpg", ".jpeg", ".png", ".webp" };

                if (!allowedExt.Contains(ext))
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "haute-notice haute-notice-error";
                    litAlert.Text = "Chỉ hỗ trợ định dạng ảnh JPG, PNG hoặc WEBP.";
                    return;
                }

                string uploadFolder = Server.MapPath("~/Content/images/stories");
                if (!Directory.Exists(uploadFolder))
                {
                    Directory.CreateDirectory(uploadFolder);
                }

                string fileName = "story_" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + ext;
                fuStoryImage.SaveAs(Path.Combine(uploadFolder, fileName));
                image = "~/Content/images/stories/" + fileName;
            }
            else
            {
                image = GetRandomProjectImage();
            }

            int userId = GetCurrentUserId();
            if (userId <= 0)
            {
                userId = 1;
            }

            BaiDang post = new BaiDang();
            post.MaNguoiDung = userId;
            post.TieuDe = title;
            post.NoiDung = content;
            post.HinhAnh = image;
            post.TrangThaiDuyet = true;

            int newId = dal.InsertPost(post);
            if (newId > 0)
            {
                try
                {
                    System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyAdminCommunityUpdated").Invoke(null, null);
                }
                catch { }
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "haute-notice haute-notice-success";
                litAlert.Text = "Cảm ơn bạn đã sẻ chia câu chuyện tuyệt đẹp cùng HAUTE Flowers.";
                txtStoryTitle.Text = "";
                txtStoryContent.Text = "";
                LoadStories();
                upStories.Update();
            }
            else
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "haute-notice haute-notice-error";
                litAlert.Text = "Có lỗi xảy ra khi lưu câu chuyện. Vui lòng thử lại.";
            }
        }

        // thích bài đăng câu chuyện
        protected void rptStories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Like")
            {
                int userId = GetCurrentUserId();
                if (userId <= 0)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "haute-notice haute-notice-error";
                    litAlert.Text = "Vui lòng đăng nhập tài khoản để yêu thích câu chuyện này.";
                    LoadStories();
                    upStories.Update();
                    return;
                }

                int postId = Convert.ToInt32(e.CommandArgument);
                if (dal.LikePostOnce(postId, userId))
                {
                    try
                    {
                        System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyCommunityUpdated").Invoke(null, null);
                    }
                    catch { }
                }
                else
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "haute-notice haute-notice-error";
                    litAlert.Text = "Mỗi tài khoản chỉ có thể yêu thích bài viết này 1 lần duy nhất.";
                }
                LoadStories();
                upStories.Update();
            }
        }
    }
}