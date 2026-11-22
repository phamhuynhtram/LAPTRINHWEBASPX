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
        public string SimulatedOtp { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["User"] != null)
                {
                    Response.Redirect("~/Default.aspx");
                    return;
                }
                SimulatedOtp = "886921";
                ViewState["SimulatedOtp"] = SimulatedOtp;
            }
            else
            {
                if (ViewState["SimulatedOtp"] != null)
                {
                    SimulatedOtp = ViewState["SimulatedOtp"].ToString();
                }
            }
        }

        protected void btnGetOtp_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            pnlOtpError.Visible = false;

            string name = txtName.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string pass = txtPassword.Text;
            string confirmPass = txtConfirmPassword.Text;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(pass))
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Vui lòng điền đầy đủ Họ tên, Số điện thoại và Mật khẩu!";
                return;
            }

            if (!Regex.IsMatch(phone, @"^0\d{9}$"))
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Số điện thoại không hợp lệ (cần gồm 10 chữ số bắt đầu bằng số 0)!";
                return;
            }

            if (pass.Length < 6)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Mật khẩu phải chứa ít nhất 6 ký tự để đảm bảo an toàn!";
                return;
            }

            if (pass != confirmPass)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Mật khẩu xác nhận không trùng khớp!";
                return;
            }

            // Lưu thông tin & mật khẩu vào ViewState để không bị mất sau khi postback từ modal
            ViewState["PendingName"] = name;
            ViewState["PendingPhone"] = phone;
            ViewState["PendingEmail"] = txtEmail.Text.Trim();
            ViewState["PendingAddress"] = txtAddress.Text.Trim();
            ViewState["PendingPassword"] = pass;

            txtPassword.Attributes["value"] = pass;
            txtConfirmPassword.Attributes["value"] = confirmPass;

            // Sinh mã OTP 6 số ngẫu nhiên mô phỏng
            Random rnd = new Random();
            SimulatedOtp = rnd.Next(100000, 999999).ToString();
            ViewState["SimulatedOtp"] = SimulatedOtp;
            txtOtpInput.Text = "";

            ScriptManager.RegisterStartupScript(this, GetType(), "openOtp", "openOtpModal();", true);
        }

        protected void btnConfirmOtp_Click(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            pnlOtpError.Visible = false;

            string entered = txtOtpInput.Text.Trim();
            if (entered != SimulatedOtp)
            {
                pnlOtpError.Visible = true;
                litOtpError.Text = "Mã OTP không chính xác. Vui lòng nhập đúng 6 số hiển thị ở trên!";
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
                    ViewState["PendingPassword"] = null;
                    var fullUser = nguoiDungDAL.GetById(newId);
                    Session["User"] = fullUser;
                    Session["UserId"] = fullUser.MaNguoiDung;
                    Session["UserRole"] = fullUser.TenVaiTro;

                    Response.Redirect("~/Default.aspx?registered=true");
                }
                else
                {
                    pnlAlert.Visible = true;
                    litAlertMsg.Text = "Số điện thoại này đã được đăng ký trước đó. Vui lòng sử dụng số khác hoặc Đăng nhập!";
                }
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Lỗi khi lưu tài khoản vào cơ sở dữ liệu: " + ex.Message;
            }
        }
    }
}