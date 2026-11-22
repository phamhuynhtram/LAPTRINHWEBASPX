using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageGardenTalk : Page
    {
        private GocTroChuyenDAL gocTroChuyenDAL = new GocTroChuyenDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPosts();
            }
        }

        private void LoadPosts()
        {
            gvPosts.DataSource = gocTroChuyenDAL.GetAllAdmin();
            gvPosts.DataBind();
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        {
            pnlPostDetail.Visible = false;
        }

        protected void gvPosts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleApprove")
            {
                var post = gocTroChuyenDAL.GetById(id);
                if (post != null)
                {
                    bool newApprove = !post.TrangThaiDuyet;
                    gocTroChuyenDAL.ApprovePost(id, newApprove);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = newApprove
                        ? "Đã duyệt hiển thị bài viết #" + id + " trên cộng đồng!"
                        : "Đã ẩn bài viết #" + id + " khỏi trang cộng đồng!";
                    LoadPosts();
                }
            }
            else if (e.CommandName == "ViewPost")
            {
                var post = gocTroChuyenDAL.GetById(id);
                if (post != null)
                {
                    pnlAlert.Visible = false;
                    pnlPostDetail.Visible = true;
                    litDetailId.Text = post.MaBaiDang.ToString();
                    litAuthor.Text = post.TenNguoiDang;
                    litCreatedDate.Text = post.NgayTao.ToString("dd/MM/yyyy HH:mm");
                    litPostTitle.Text = post.TieuDe;
                    litPostContent.Text = post.NoiDung;

                    if (!string.IsNullOrEmpty(post.HinhAnh))
                    {
                        imgPostPhoto.Visible = true;
                        imgPostPhoto.ImageUrl = ResolveUrl("~" + post.HinhAnh);
                    }
                    else
                    {
                        imgPostPhoto.Visible = false;
                    }
                }
            }
            else if (e.CommandName == "DeletePost")
            {
                try
                {
                    gocTroChuyenDAL.DeletePost(id);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa bài viết #" + id + " thành công!";
                    pnlPostDetail.Visible = false;
                    LoadPosts();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa bài viết này!";
                }
            }
        }
    }
}