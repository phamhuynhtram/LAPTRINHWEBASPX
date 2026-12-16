using System;
using System.Text.RegularExpressions;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Register : Page
    {
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;

            if (!IsPostBack)
            {
                if (Session["User"] != null)
                {
                    Response.Redirect("~/Default.aspx");
                    return;
                }
            }
        }

        private void ShowNotifyModal(string title, string message)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
        }

        // gửi mail xác thực đăng ký
        protected void btnGetOtp_Click(object sender, EventArgs e)
        {
            pnlOtpError.Visible = false;

            string name = txtName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string email = txtEmail.Text.Trim();
            string pass = txtPassword.Text;
            string confirmPass = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(pass))
            {
                ShowNotifyModal("Thiếu Thông Tin Bắt Buộc", "Vui lòng điền đầy đủ Họ tên, Số điện thoại, Email và Mật khẩu!");
                return;
            }

            if (!Regex.IsMatch(phone, @"^0\d{9}$"))
            {
                ShowNotifyModal("Số Điện Thoại Chưa Đúng", "Số điện thoại phải gồm 10 chữ số và bắt đầu bằng số 0!");
                return;
            }

            if (!Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowNotifyModal("Email Không Hợp Lệ", "Vui lòng nhập đúng định dạng địa chỉ email (ví dụ: tenban@gmail.com) để nhận mã OTP!");
                return;
            }

            if (nguoiDungDAL.IsEmailExists(email))
            {
                ShowNotifyModal("Email Đã Được Sử Dụng", "Địa chỉ email này đã liên kết với một tài khoản khác. Vui lòng dùng email khác hoặc chọn Quên mật khẩu!");
                return;
            }

            if (pass.Length < 6)
            {
                ShowNotifyModal("Mật Khẩu Quá Ngắn", "Mật khẩu phải chứa ít nhất 6 ký tự để đảm bảo an toàn!");
                return;
            }

            if (pass != confirmPass)
            {
                ShowNotifyModal("Mật Khẩu Không Khớp", "Mật khẩu xác nhận không trùng khớp với mật khẩu đã nhập!");
                return;
            }

            try
            {
                Random rnd = new Random();
                string otpCode = rnd.Next(100000, 999999).ToString();

                // Gửi mã OTP thật qua Gmail
                NguoiDungDAL.SendOtpEmail(email, otpCode, "Xác Thực Đăng Ký Tài Khoản");

                Session["RegOtpCode"] = otpCode;
                Session["RegOtpExpire"] = DateTime.UtcNow.AddMinutes(5);

                ViewState["PendingName"] = name;
                ViewState["PendingPhone"] = phone;
                ViewState["PendingEmail"] = email;
                ViewState["PendingAddress"] = txtAddress.Text.Trim();
                ViewState["PendingPassword"] = pass;

                txtPassword.Attributes["value"] = pass;
                txtConfirmPassword.Attributes["value"] = confirmPass;
                txtOtpInput.Text = "";

                ScriptManager.RegisterStartupScript(this, GetType(), "openOtp", "openOtpModal();", true);
            }
            catch (Exception ex)
            {
                ShowNotifyModal("Không Thể Gửi Email OTP", "Hệ thống chưa gửi được mã xác thực tới email của bạn. Chi tiết: " + ex.Message);
            }
        }

        // đăng ký tài khoản
        protected void btnConfirmOtp_Click(object sender, EventArgs e)
        {
            pnlOtpError.Visible = false;

            string entered = txtOtpInput.Text.Trim();
            string savedOtp = Session["RegOtpCode"] as string;
            DateTime? expireTime = Session["RegOtpExpire"] as DateTime?;

            if (string.IsNullOrEmpty(savedOtp) || !expireTime.HasValue || DateTime.UtcNow > expireTime.Value)
            {
                pnlOtpError.Visible = true;
                litOtpError.Text = "Mã OTP đã hết hạn (quá 5 phút). Vui lòng đóng khung này và bấm gửi lại mã mới!";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenOtp", "openOtpModal();", true);
                return;
            }

            if (entered != savedOtp)
            {
                pnlOtpError.Visible = true;
                litOtpError.Text = "Mã OTP không chính xác. Vui lòng kiểm tra lại hộp thư email của bạn!";
                ScriptManager.RegisterStartupScript(this, GetType(), "reopenOtp", "openOtpModal();", true);
                return;
            }

            try
            {
                string nameToSave = ViewState["PendingName"] != null ? ViewState["PendingName"].ToString() : txtName.Text.Trim();
                string phoneToSave = ViewState["PendingPhone"] != null ? ViewState["PendingPhone"].ToString() : txtPhone.Text.Trim();
                string emailToSave = ViewState["PendingEmail"] != null ? ViewState["PendingEmail"].ToString() : txtEmail.Text.Trim();
                string addressToSave = ViewState["PendingAddress"] != null ? ViewState["PendingAddress"].ToString() : txtAddress.Text.Trim();
                string passwordToSave = ViewState["PendingPassword"] != null ? ViewState["PendingPassword"].ToString() : txtPassword.Text;
                var user = new NguoiDung
                {
                    HoTen = nameToSave,
                    SoDienThoai = phoneToSave,
                    Email = emailToSave,
                    DiaChi = addressToSave
                };

                int newId = nguoiDungDAL.Register(user, passwordToSave);
                if (newId > 0)
                {
                    Session.Remove("RegOtpCode");
                    Session.Remove("RegOtpExpire");
                    ViewState["PendingPassword"] = null;

                    var fullUser = nguoiDungDAL.GetById(newId);
                    Session["User"] = fullUser;
                    Session["UserId"] = fullUser.MaNguoiDung;
                    Session["UserRole"] = fullUser.TenVaiTro;

                    Response.Redirect("~/Default.aspx?registered=true");
                }
                else
                {
                    ShowNotifyModal("Số Điện Thoại Đã Tồn Tại", "Số điện thoại này đã được đăng ký trước đó. Vui lòng sử dụng số khác hoặc Đăng nhập!");
                }
            }
            catch (Exception ex)
            {
                ShowNotifyModal("Lỗi Tạo Tài Khoản", "Không thể lưu tài khoản vào hệ thống: " + ex.Message);
            }
        }
    }
}