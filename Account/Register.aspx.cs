using System;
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

            // Sinh mã OTP 6 số ngẫu nhiên mô phỏng
            Random rnd = new Random();
            SimulatedOtp = rnd.Next(100000, 999999).ToString();
            ViewState["SimulatedOtp"] = SimulatedOtp;

            // Bật modal OTP
            ScriptManager.RegisterStartupScript(this, GetType(), "openOtp", "openOtpModal();", true);
        }

        protected void btnConfirmOtp_Click(object sender, EventArgs e)
        {
            string entered = txtOtpInput.Text.Trim();
            if (entered != SimulatedOtp)
            {
                pnlAlert.Visible = true;
                litAlertMsg.Text = "Mã OTP không chính xác. Vui lòng nhập đúng 6 số hiển thị trên màn hình!";
                return;
            }

            // Tạo người dùng
            var user = new NguoiDung
            {
                HoTen = txtName.Text.Trim(),
                SoDienThoai = txtPhone.Text.Trim(),
                Email = txtEmail.Text.Trim(),
                DiaChi = txtAddress.Text.Trim()
            };

            int newId = nguoiDungDAL.Register(user, txtPassword.Text);
            if (newId > 0)
            {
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
    }
}
