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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadPosts();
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

        // tải danh sách bài đăng cộng đồng
        private void LoadPosts()
        {
            gvPosts.DataSource = gocTroChuyenDAL.GetAllAdmin();
            gvPosts.DataBind();
        }

        protected void btnCloseDetail_Click(object sender, EventArgs e)
        {
            pnlPostDetail.Visible = false;
        }

        // duyệt và quản lý bài đăng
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
                    try
                    {
                        var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                        syncType.GetMethod("NotifyCommunityUpdated").Invoke(null, null);
                        object verObj = syncType.GetMethod("GetGardenTalkVersion").Invoke(null, null);
                        if (verObj != null)
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "SyncGardenTalkVer", "if(window.syncAdminGardenTalkVersion){window.syncAdminGardenTalkVersion('" + verObj.ToString() + "');}", true);
                        }
                    }
                    catch { }
                    if (newApprove)
                    {
                        ShowNotifyModal("Đã Duyệt Bài Viết", "Đã duyệt hiển thị bài viết #" + id + " trên trang cộng đồng thành công.");
                    }
                    else
                    {
                        ShowNotifyModal("Đã Ẩn Bài Viết", "Đã ẩn bài viết #" + id + " khỏi trang cộng đồng thành công.");
                    }
                    LoadPosts();
                }
            }
            else if (e.CommandName == "ViewPost")
            {
                var post = gocTroChuyenDAL.GetById(id);
                if (post != null)
                {
                    pnlNotifyModal.Visible = false;
                    pnlPostDetail.Visible = true;
                    litDetailId.Text = post.MaBaiDang.ToString();
                    litAuthor.Text = post.TenNguoiDang;
                    litCreatedDate.Text = post.NgayTao.ToString("dd/MM/yyyy HH:mm");
                    litPostTitle.Text = post.TieuDe;
                    litPostContent.Text = post.NoiDung;

                    if (!string.IsNullOrWhiteSpace(post.HinhAnh))
                    {
                        string imgPath = post.HinhAnh.Trim();
                        if (!imgPath.StartsWith("~") && !imgPath.StartsWith("http", StringComparison.OrdinalIgnoreCase) && !imgPath.StartsWith("/"))
                        {
                            imgPath = "~/" + imgPath.TrimStart('/');
                        }
                        imgPostPhoto.Visible = true;
                        imgPostPhoto.ImageUrl = imgPath;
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
                    try
                    {
                        var syncType = System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx");
                        syncType.GetMethod("NotifyCommunityUpdated").Invoke(null, null);
                        object verObj = syncType.GetMethod("GetGardenTalkVersion").Invoke(null, null);
                        if (verObj != null)
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "SyncGardenTalkVer", "if(window.syncAdminGardenTalkVersion){window.syncAdminGardenTalkVersion('" + verObj.ToString() + "');}", true);
                        }
                    }
                    catch { }
                    ShowNotifyModal("Đã Xóa Bài Viết", "Đã xóa bài viết cộng đồng #" + id + " thành công.");
                    pnlPostDetail.Visible = false;
                    LoadPosts();
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Bài Viết", "Đã xảy ra lỗi trong quá trình xóa bài viết này.", true);
                }
            }
        }
    }
}