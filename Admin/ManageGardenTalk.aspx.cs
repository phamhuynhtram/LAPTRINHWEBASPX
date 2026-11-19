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

        protected void gvPosts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ToggleApprove")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                // toggle
                gocTroChuyenDAL.ApprovePost(id, true);
                LoadPosts();
            }
        }
    }
}
