<%@ Page Title="Quên Mật Khẩu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="HuynhTramFlowers.Account.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-card {
            background-color: #FFFFFF;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 10px 40px rgba(42, 27, 20, 0.08);
            border: 1px solid #ECE5DE;
            max-width: 480px;
            margin: 0 auto;
        }
        .step-pills {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-bottom: 22px;
        }
        .step-pill {
            height: 4px;
            width: 48px;
            border-radius: 99px;
            background: #EAE0D5;
            transition: all 0.3s;
        }
        .step-pill.active {
            background: #872F35;
        }
        .haute-modal-backdrop {
            position: fixed;
            inset: 0;
            background: rgba(34, 21, 16, 0.42);
            backdrop-filter: blur(2px);
            z-index: 9999;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .haute-modal-card {
            position: relative;
            width: 100%;
            max-width: 410px;
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
            border: 1px solid #D8C092;
            border-radius: 22px;
            padding: 34px 28px 26px;
            text-align: center;
            box-shadow: 0 20px 50px rgba(34, 21, 16, 0.22);
        }
        .haute-modal-icon {
            width: 56px;
            height: 56px;
            margin: 0 auto 14px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .haute-modal-icon.success {
            background: #F9F2E7;
            border: 1px solid #C9A961;
            color: #7A3B3B;
        }
        .haute-modal-icon.error {
            background: #FDF1F0;
            border: 1px solid #D98A8A;
            color: #9E2A2B;
        }
        .haute-modal-eyebrow {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 2.2px;
            text-transform: uppercase;
            color: #9C7228;
            margin-bottom: 6px;
        }
        .haute-modal-title {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 1.4rem;
            font-weight: 700;
            color: #2A1B14;
            margin-bottom: 10px;
        }
        .haute-modal-divider {
            width: 46px;
            height: 1px;
            background: #D1B073;
            margin: 0 auto 14px;
        }
        .haute-modal-msg {
            font-size: 14px;
            color: #5E4D48;
            line-height: 1.65;
            margin-bottom: 22px;
        }
        .haute-modal-ok {
            min-width: 140px;
            padding: 10px 28px;
            border-radius: 12px;
            border: none;
            background-color: #872F35;
            color: #FFFFFF;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 1px;
            cursor: pointer;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlNotifyModal" runat="server" Visible="false">
        <div id="hauteNotifyBackdrop" class="haute-modal-backdrop" onclick="if(event.target === this) closeHauteNotifyModal();">
            <div class="haute-modal-card">
                <asp:Panel ID="pnlIconSuccess" runat="server" Visible="false" CssClass="haute-modal-icon success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12" />
                    </svg>
                </asp:Panel>
                <asp:Panel ID="pnlIconError" runat="server" CssClass="haute-modal-icon error">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                    </svg>
                </asp:Panel>
                <div class="haute-modal-eyebrow">HAUTE ATELIER</div>
                <div class="haute-modal-title"><asp:Literal ID="litModalTitle" runat="server">Thông Báo</asp:Literal></div>
                <div class="haute-modal-divider"></div>
                <div class="haute-modal-msg"><asp:Literal ID="litAlertMsg" runat="server"></asp:Literal></div>
                <button type="button" class="haute-modal-ok" onclick="closeHauteNotifyModal()">ĐÃ HIỂU</button>
            </div>
        </div>
    </asp:Panel>

    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <div class="auth-card">
                <div class="text-center mb-3">
                    <span class="text-uppercase d-block mb-1" style="font-size: 11px; font-weight: 700; letter-spacing: 2px; color: #9C7228;">
                        KHÔI PHỤC TÀI KHOẢN
                    </span>
                    <h2 class="serif-title" style="font-size: 26px; color: #2A1B14;">Quên Mật Khẩu</h2>
                </div>

                <!-- Thanh tiến trình 3 bước -->
                <div class="step-pills">
                    <div class='step-pill <%= CurrentStep >= 1 ? "active" : "" %>'></div>
                    <div class='step-pill <%= CurrentStep >= 2 ? "active" : "" %>'></div>
                    <div class='step-pill <%= CurrentStep >= 3 ? "active" : "" %>'></div>
                </div>

                <!-- BƯỚC 1: NHẬP EMAIL ĐÃ ĐĂNG KÝ -->
                <asp:Panel ID="pnlStep1" runat="server" Visible="true">
                    <p class="text-muted text-center mb-4" style="font-size: 13.5px;">
                        Nhập địa chỉ email đã đăng ký tài khoản. Chúng tôi sẽ gửi mã OTP 6 số để xác minh danh tính của bạn.
                    </p>
                    <div class="mb-4">
                        <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ Email <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="email@gmail.com"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnSendOtp" runat="server" Text="GỬI MÃ OTP KHÔI PHỤC" CssClass="btn btn-dark w-100 py-2" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600;" OnClick="btnSendOtp_Click" />
                </asp:Panel>

                <!-- BƯỚC 2: NHẬP MÃ OTP TỪ EMAIL -->
                <asp:Panel ID="pnlStep2" runat="server" Visible="false">
                    <p class="text-muted text-center mb-3" style="font-size: 13.5px;">
                        Mã OTP gồm 6 chữ số đã được gửi tới hộp thư<br/>
                        <strong style="color: #872F35;"><asp:Literal ID="litTargetEmail" runat="server"></asp:Literal></strong>
                    </p>
                    <div class="mb-4">
                        <label class="form-label fw-bold" style="font-size: 13px;">Nhập 6 số OTP xác nhận:</label>
                        <asp:TextBox ID="txtOtp" runat="server" CssClass="form-control text-center fw-bold" style="font-size: 22px; letter-spacing: 8px; border-radius: 12px;" MaxLength="6" inputmode="numeric" oninput="this.value = this.value.replace(/[^0-9]/g, '');" placeholder="••••••"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnVerifyOtp" runat="server" Text="XÁC MINH MÃ OTP" CssClass="btn btn-dark w-100 py-2 mb-2" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600;" OnClick="btnVerifyOtp_Click" />
                    <div class="text-center mt-2">
                        <asp:LinkButton ID="lnkResendOtp" runat="server" OnClick="btnSendOtp_Click" style="font-size: 12.5px; color: #872F35; text-decoration: none;">Gửi lại mã OTP mới</asp:LinkButton>
                    </div>
                </asp:Panel>

                <!-- BƯỚC 3: CẬP NHẬT MẬT KHẨU MỚI & XÁC NHẬN -->
                <asp:Panel ID="pnlStep3" runat="server" Visible="false">
                    <p class="text-muted text-center mb-4" style="font-size: 13.5px;">
                        Xác minh thành công! Vui lòng thiết lập mật khẩu mới cho tài khoản của bạn.
                    </p>
                    <div class="mb-3">
                        <label class="form-label fw-bold" style="font-size: 13px;">Mật khẩu mới <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Tối thiểu 6 ký tự"></asp:TextBox>
                    </div>
                    <div class="mb-4">
                        <label class="form-label fw-bold" style="font-size: 13px;">Xác nhận mật khẩu mới <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Nhập lại mật khẩu mới"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnResetPassword" runat="server" Text="CẬP NHẬT MẬT KHẨU MỚI" CssClass="btn btn-dark w-100 py-2" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600;" OnClick="btnResetPassword_Click" />
                </asp:Panel>

                <div class="text-center mt-4" style="font-size: 13.5px;">
                    <a href="<%= ResolveUrl("~/Account/Login.aspx") %>" style="color: #872F35; font-weight: 600; text-decoration: none;">← Quay lại Đăng nhập</a>
                </div>
            </div>
        </div>
    </section>

    <script>
// @ts-nocheck
function closeHauteNotifyModal() {
    var modal = document.getElementById('hauteNotifyBackdrop');
    if (modal) modal.style.display = 'none';
}
</script>
</asp:Content>