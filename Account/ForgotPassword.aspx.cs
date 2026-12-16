using System;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Account
{
    public partial class ForgotPassword : Page
    {
        private NguoiDungDAL nguoiDungDAL = new NguoiDungDAL();

        public int CurrentStep
        {
            get { return ViewState["CurrentStep"] != null ? (int)ViewState["CurrentStep"] : 1; }
            set { ViewState["CurrentStep"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                SwitchStep(1);
            }
        }

        private void SwitchStep(int step)
        {
            CurrentStep = step;
            pnlStep1.Visible = (step == 1);
            pnlStep2.Visible = (step == 2);
            pnlStep3.Visible = (step == 3);
        }

        private void ShowNotifyModal(string title, string message, bool isError = true)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
            pnlIconSuccess.Visible = !isError;
            pnlIconError.Visible = isError;
        }

        // gửi mail quên mật khẩu
        protected void btnSendOtp_Click(object sender, EventArgs e)
        {
            string email = (CurrentStep == 2 && Session["ResetEmail"] != null)
                ? Session["ResetEmail"].ToString()
                : txtEmail.Text.Trim();

            if (string.IsNullOrEmpty(email))
            {
                ShowNotifyModal("Thiếu Email", "Vui lòng nhập địa chỉ email đã đăng ký tài khoản của bạn!");
                return;
            }

            var user = nguoiDungDAL.GetByEmail(email);
            if (user == null)
            {
                ShowNotifyModal("Không Tìm Thấy Tài Khoản", "Địa chỉ email này chưa được đăng ký hoặc tài khoản đang bị khóa!");
                return;
            }

            try
            {
                Random rnd = new Random();
                string otpCode = rnd.Next(100000, 999999).ToString();

                NguoiDungDAL.SendOtpEmail(email, otpCode, "Khôi Phục Mật Khẩu");

                Session["ResetEmail"] = email;
                Session["ResetOtpCode"] = otpCode;
                Session["ResetOtpExpire"] = DateTime.UtcNow.AddMinutes(5);
                Session["ResetVerified"] = false;

                litTargetEmail.Text = email;
                txtOtp.Text = "";
                SwitchStep(2);

                if (sender == lnkResendOtp)
                {
                    ShowNotifyModal("Đã Gửi Lại Mã OTP", "Mã OTP mới gồm 6 chữ số đã được gửi tới hộp thư " + email + ".", false);
                }
            }
            catch (Exception ex)
            {
                ShowNotifyModal("Lỗi Gửi Email", "Không thể gửi mã OTP tới email lúc này. Chi tiết: " + ex.Message);
            }
        }

        // xác thực mã otp
        protected void btnVerifyOtp_Click(object sender, EventArgs e)
        {
            string enteredOtp = txtOtp.Text.Trim();
            string savedOtp = Session["ResetOtpCode"] as string;
            DateTime? expireTime = Session["ResetOtpExpire"] as DateTime?;

            if (string.IsNullOrEmpty(savedOtp) || !expireTime.HasValue || DateTime.UtcNow > expireTime.Value)
            {
                ShowNotifyModal("Mã OTP Hết Hạn", "Mã OTP đã quá thời hạn 5 phút. Vui lòng bấm gửi lại mã OTP mới!");
                return;
            }

            if (enteredOtp != savedOtp)
            {
                ShowNotifyModal("Mã OTP Chưa Đúng", "Mã OTP bạn nhập không khớp với mã đã gửi trong email. Vui lòng kiểm tra lại!");
                return;
            }

            Session["ResetVerified"] = true;
            SwitchStep(3);
        }

        // đặt lại mật khẩu
        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            bool isVerified = Session["ResetVerified"] != null && (bool)Session["ResetVerified"];
            string email = Session["ResetEmail"] as string;

            if (!isVerified || string.IsNullOrEmpty(email))
            {
                SwitchStep(1);
                ShowNotifyModal("Phiên Làm Việc Hết Hạn", "Vui lòng thực hiện xác minh email lại từ đầu!");
                return;
            }

            string newPass = txtNewPassword.Text;
            string confirmPass = txtConfirmNewPassword.Text;

            if (string.IsNullOrEmpty(newPass) || newPass.Length < 6)
            {
                ShowNotifyModal("Mật Khẩu Chưa Hợp Lệ", "Mật khẩu mới phải chứa ít nhất 6 ký tự!");
                return;
            }

            if (newPass != confirmPass)
            {
                ShowNotifyModal("Xác Nhận Không Khớp", "Mật khẩu xác nhận không trùng khớp với mật khẩu mới!");
                return;
            }

            if (nguoiDungDAL.ResetPasswordByEmail(email, newPass))
            {
                Session.Remove("ResetEmail");
                Session.Remove("ResetOtpCode");
                Session.Remove("ResetOtpExpire");
                Session.Remove("ResetVerified");

                Response.Redirect("~/Account/Login.aspx?reset=success");
            }
            else
            {
                ShowNotifyModal("Cập Nhật Thất Bại", "Không thể cập nhật mật khẩu lúc này. Vui lòng thử lại sau!");
            }
        }
    }
}