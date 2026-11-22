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
                LoadRoles();
                LoadUsers();
            }
        }

        private void LoadRoles()
        {
            ddlRole.DataSource = nguoiDungDAL.GetAllRoles();
            ddlRole.DataTextField = "TenVaiTro";
            ddlRole.DataValueField = "MaVaiTro";
            ddlRole.DataBind();
        }

        private void LoadUsers()
        {
            gvUsers.DataSource = nguoiDungDAL.GetAllUsers();
            gvUsers.DataBind();
        }

        protected void btnShowAddUser_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            pnlUserForm.Visible = true;
            litUserFormTitle.Text = "Thêm Mới Tài Khoản";
            litPassLabel.Text = "Mật khẩu đăng nhập *";
            hfUserId.Value = "0";
            txtFullName.Text = "";
            txtPhone.Text = "";
            txtPhone.Enabled = true;
            txtEmail.Text = "";
            txtAddress.Text = "";
            txtPoints.Text = "0";
            ddlStatus.SelectedValue = "HoatDong";
            if (ddlRole.Items.FindByValue("3") != null) ddlRole.SelectedValue = "3";
            txtPassword.Attributes["placeholder"] = "Nhập mật khẩu cho tài khoản mới...";
        }

        protected void btnCancelUser_Click(object sender, EventArgs e)
        {
            pnlUserForm.Visible = false;
        }

        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int uId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleLock")
            {
                var currentUser = Session["User"] as NguoiDung;
                if (currentUser != null && currentUser.MaNguoiDung == uId)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể tự khóa tài khoản quản trị đang đăng nhập!";
                    return;
                }

                var u = nguoiDungDAL.GetById(uId);
                if (u != null)
                {
                    string newStatus = u.TrangThai == "HoatDong" ? "BiKhoa" : "HoatDong";
                    nguoiDungDAL.ToggleStatus(uId, newStatus);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã cập nhật trạng thái người dùng #" + uId + " thành công!";
                    LoadUsers();
                }
            }
            else if (e.CommandName == "EditUser")
            {
                var u = nguoiDungDAL.GetById(uId);
                if (u != null)
                {
                    pnlAlert.Visible = false;
                    pnlUserForm.Visible = true;
                    litUserFormTitle.Text = "Chỉnh Sửa & Phân Quyền Người Dùng #" + u.MaNguoiDung;
                    litPassLabel.Text = "Đặt lại mật khẩu mới (Bỏ trống nếu giữ nguyên)";
                    hfUserId.Value = u.MaNguoiDung.ToString();
                    txtFullName.Text = u.HoTen;
                    txtPhone.Text = u.SoDienThoai;
                    txtPhone.Enabled = false;
                    txtEmail.Text = u.Email;
                    txtAddress.Text = u.DiaChi;
                    txtPoints.Text = u.DiemTichLuy.ToString();
                    ddlStatus.SelectedValue = u.TrangThai;
                    if (ddlRole.Items.FindByValue(u.MaVaiTro.ToString()) != null)
                    {
                        ddlRole.SelectedValue = u.MaVaiTro.ToString();
                    }
                    txtPassword.Attributes["placeholder"] = "Nhập mật khẩu mới nếu muốn đổi...";
                }
            }
            else if (e.CommandName == "DeleteUser")
            {
                var currentUser = Session["User"] as NguoiDung;
                if (currentUser != null && currentUser.MaNguoiDung == uId)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể tự xóa tài khoản quản trị đang đăng nhập!";
                    return;
                }

                try
                {
                    nguoiDungDAL.Delete(uId);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa người dùng #" + uId + " thành công!";
                    LoadUsers();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa người dùng này vì đã có dữ liệu đơn hàng liên quan (Hãy dùng tính năng Khóa tài khoản)!";
                }
            }
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfUserId.Value);
            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(phone))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập đầy đủ Họ tên và Số điện thoại!";
                return;
            }

            int points = 0;
            int.TryParse(txtPoints.Text, out points);
            int roleId = Convert.ToInt32(ddlRole.SelectedValue);

            if (id == 0)
            {
                if (string.IsNullOrEmpty(password))
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Vui lòng nhập mật khẩu cho tài khoản mới!";
                    return;
                }

                var newUser = new NguoiDung
                {
                    HoTen = fullName,
                    SoDienThoai = phone,
                    Email = txtEmail.Text.Trim(),
                    DiaChi = txtAddress.Text.Trim(),
                    DiemTichLuy = points,
                    MaVaiTro = roleId
                };

                int result = nguoiDungDAL.Register(newUser, password);
                if (result == -1)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Số điện thoại này đã được đăng ký trong hệ thống!";
                    return;
                }

                if (ddlStatus.SelectedValue == "BiKhoa")
                {
                    nguoiDungDAL.ToggleStatus(result, "BiKhoa");
                }

                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Thêm tài khoản mới thành công!";
            }
            else
            {
                var editUser = new NguoiDung
                {
                    MaNguoiDung = id,
                    HoTen = fullName,
                    Email = txtEmail.Text.Trim(),
                    DiaChi = txtAddress.Text.Trim(),
                    DiemTichLuy = points,
                    MaVaiTro = roleId,
                    TrangThai = ddlStatus.SelectedValue
                };

                nguoiDungDAL.AdminUpdateUser(editUser, password);
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Cập nhật thông tin và phân quyền người dùng #" + id + " thành công!";
            }

            pnlUserForm.Visible = false;
            LoadUsers();
        }
    }
}