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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadRoles();
                LoadUsers();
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

        // tải danh sách vai trò
        private void LoadRoles()
        {
            ddlRole.DataSource = nguoiDungDAL.GetAllRoles();
            ddlRole.DataTextField = "TenVaiTro";
            ddlRole.DataValueField = "MaVaiTro";
            ddlRole.DataBind();
        }

        // tải danh sách người dùng
        private void LoadUsers()
        {
            gvUsers.DataSource = nguoiDungDAL.GetAllUsers();
            gvUsers.DataBind();
        }

        // mở form thêm người dùng
        protected void btnShowAddUser_Click(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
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

        // khóa sửa xóa người dùng
        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int uId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ToggleLock")
            {
                var currentUser = Session["User"] as NguoiDung;
                if (currentUser != null && currentUser.MaNguoiDung == uId)
                {
                    ShowNotifyModal("Thao Tác Bị Từ Chối", "Không thể tự khóa tài khoản quản trị đang đăng nhập.", true);
                    return;
                }

                var u = nguoiDungDAL.GetById(uId);
                if (u != null)
                {
                    string newStatus = u.TrangThai == "HoatDong" ? "BiKhoa" : "HoatDong";
                    nguoiDungDAL.ToggleStatus(uId, newStatus);
                    string actionMsg = newStatus == "BiKhoa"
                        ? "Đã khóa tài khoản người dùng #" + uId + " thành công."
                        : "Đã mở khóa tài khoản người dùng #" + uId + " thành công.";
                    ShowNotifyModal("Cập Nhật Trạng Thái", actionMsg);
                    LoadUsers();
                }
            }
            else if (e.CommandName == "EditUser")
            {
                var u = nguoiDungDAL.GetById(uId);
                if (u != null)
                {
                    pnlNotifyModal.Visible = false;
                    pnlUserForm.Visible = true;
                    litUserFormTitle.Text = "Chỉnh Sửa & Phân Quyền Người Dùng #" + u.MaNguoiDung;
                    litPassLabel.Text = "Đặt lại mật khẩu mới (Bỏ trống nếu giữ nguyên)";
                    hfUserId.Value = u.MaNguoiDung.ToString();
                    txtFullName.Text = u.HoTen;
                    txtPhone.Text = u.SoDienThoai;
                    txtPhone.Enabled = true; // Mở khóa cho phép chỉnh sửa / thêm số điện thoại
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
                    ShowNotifyModal("Thao Tác Bị Từ Chối", "Không thể tự xóa tài khoản quản trị đang đăng nhập.", true);
                    return;
                }

                try
                {
                    nguoiDungDAL.Delete(uId);
                    ShowNotifyModal("Đã Xóa Tài Khoản", "Đã xóa vĩnh viễn người dùng #" + uId + " khỏi hệ thống thành công.");
                    LoadUsers();
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Tài Khoản", "Không thể xóa người dùng này vì đã có dữ liệu đơn hàng liên quan (Hãy dùng tính năng Khóa tài khoản).", true);
                }
            }
        }

        // lưu thông tin người dùng
        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfUserId.Value);
            string fullName = txtFullName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(phone))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng nhập đầy đủ Họ tên và Số điện thoại trước khi lưu.", true);
                return;
            }

            int points = 0;
            int.TryParse(txtPoints.Text, out points);
            int roleId = Convert.ToInt32(ddlRole.SelectedValue);

            if (id == 0)
            {
                if (string.IsNullOrEmpty(password))
                {
                    ShowNotifyModal("Thiếu Mật Khẩu", "Vui lòng nhập mật khẩu cho tài khoản mới.", true);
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
                    ShowNotifyModal("Số Điện Thoại Đã Tồn Tại", "Số điện thoại này đã được đăng ký trong hệ thống.", true);
                    return;
                }

                if (ddlStatus.SelectedValue == "BiKhoa")
                {
                    nguoiDungDAL.ToggleStatus(result, "BiKhoa");
                }

                ShowNotifyModal("Thêm Mới Thành Công", "Đã tạo tài khoản cho \"" + fullName + "\" thành công.");
            }
            else
            {
                var editUser = new NguoiDung
                {
                    MaNguoiDung = id,
                    HoTen = fullName,
                    SoDienThoai = phone, 
                    Email = txtEmail.Text.Trim(),
                    DiaChi = txtAddress.Text.Trim(),
                    DiemTichLuy = points,
                    MaVaiTro = roleId,
                    TrangThai = ddlStatus.SelectedValue
                };

               
                bool isUpdated = nguoiDungDAL.AdminUpdateUser(editUser, password);
                if (!isUpdated)
                {
                    ShowNotifyModal("Số Điện Thoại Đã Tồn Tại", "Số điện thoại này đã được sử dụng cho một tài khoản khác.", true);
                    return;
                }

                ShowNotifyModal("Cập Nhật Thành Công", "Đã cập nhật thông tin và phân quyền người dùng #" + id + " thành công.");
            }

            pnlUserForm.Visible = false;
            LoadUsers();
        }
    }
}