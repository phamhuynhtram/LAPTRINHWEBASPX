using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class GardenTalk : Page
    {
        private GocTroChuyenDAL dal = new GocTroChuyenDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["NguoiDung"] != null)
                {
                    NguoiDung user = (NguoiDung)Session["NguoiDung"];
                    txtAuthorName.Text = user.HoTen;
                }
                LoadStories();
            }
        }

        private void LoadStories()
        {
            try
            {
                List<BaiDang> list = dal.GetAllApproved();
                rptStories.DataSource = list;
                rptStories.DataBind();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Loi load stories: " + ex.Message);
            }
        }

        protected void btnSubmitStory_Click(object sender, EventArgs e)
        {
            string author = txtAuthorName.Text.Trim();
            string title = txtStoryTitle.Text.Trim();
            string content = txtStoryContent.Text.Trim();
            string image = txtStoryImage.Text.Trim();

            if (string.IsNullOrEmpty(author) || string.IsNullOrEmpty(title) || string.IsNullOrEmpty(content))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger rounded-4 text-center mb-4";
                litAlert.Text = "Vui lòng nhập đầy đủ họ tên, tiêu đề và nội dung câu chuyện!";
                return;
            }

            if (string.IsNullOrEmpty(image))
            {
                image = "~/Content/images/hoa3.jpg";
            }

            int userId = 1;
            if (Session["NguoiDung"] != null)
            {
                NguoiDung u = (NguoiDung)Session["NguoiDung"];
                userId = u.MaNguoiDung;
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
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success rounded-4 text-center mb-4";
                litAlert.Text = "Cảm ơn bạn đã sẻ chia câu chuyện tuyệt đẹp cùng HAUTE Flowers!";
                txtStoryTitle.Text = "";
                txtStoryContent.Text = "";
                txtStoryImage.Text = "";
                LoadStories();
                upStories.Update();
            }
            else
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger rounded-4 text-center mb-4";
                litAlert.Text = "Có lỗi xảy ra khi lưu câu chuyện. Vui lòng thử lại!";
            }
        }

        protected void rptStories_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Like")
            {
                int postId = Convert.ToInt32(e.CommandArgument);
                dal.LikePost(postId);
                LoadStories();
                upStories.Update();
            }
        }
    }
}