using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageUsers : Page
    {
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            gvUsers.DataSource = nguoiDungDAL.GetAllUsers();
            gvUsers.DataBind();
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ToggleLock")
            {
                int uId = Convert.ToInt32(e.CommandArgument);
                var u = nguoiDungDAL.GetById(uId);
                if (u != null)
                {
                    string newStatus = u.TrangThai == "HoatDong" ? "BiKhoa" : "HoatDong";
                    nguoiDungDAL.ToggleStatus(uId, newStatus);
                    pnlAlert.Visible = true;
                    litAlertMsg.Text = "Đã cập nhật trạng thái người dùng #" + uId + " thành công!";
                    LoadUsers();
                }
            }
        }
    }
}
