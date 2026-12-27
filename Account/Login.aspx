<%@ Page Title="Đăng Nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="HuynhTramFlowers.Account.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="https://accounts.google.com/gsi/client" async defer></script>
   <style>
    .auth-page-wrap {
        background-color: #FFFBF7;
        display: flex;
        justify-content: center;
        align-items: center;
        width: 100%;
        min-height: calc(100vh - 120px);
        padding: 40px 16px;
    }
    .auth-card {
        background-color: #FFFFFF;
        border-radius: 24px;
        padding: 16px 34px;
        box-shadow: 0 10px 40px rgba(42, 27, 20, 0.08);
        border: 1px solid #ECE5DE;
        width: 100%;
        max-width: 440px;
        height: auto;
        margin: 0 auto;
    }
    .auth-title {
        font-family: var(--font-heading);
        font-size: 28px;
        color: #2A1B14;
        font-weight: 700;
    }
    .auth-card .form-control {
        border: 1.5px solid #DCD5CE;
        transition: border-color 0.2s ease;
    }
    .auth-card .form-control:hover {
        border-color: #8C7A70;
    }
    .auth-card .form-control:focus {
        border: 1.5px solid #6E4E3D !important;
        box-shadow: 0 0 0 2.5px rgba(110, 78, 61, 0.12) !important;
        outline: none !important;
    }
    .custom-asp-checkbox input[type="checkbox"] {
        width: 16px;
        height: 16px;
        margin-right: 8px;
        vertical-align: middle;
        accent-color: #872F35;
        cursor: pointer;
    }
    .password-wrapper {
        position: relative;
    }
       input[type="password"]::-ms-reveal,
       input[type="password"]::-ms-clear {
       display: none !important;
       }
    .password-wrapper .form-control {
        padding-right: 42px;
    }
    .btn-toggle-pass {
        position: absolute;
        right: 10px;
        top: 50%;
        transform: translateY(-50%);
        border: none;
        background: transparent;
        color: #7A6A63;
        padding: 4px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
    }
    .btn-toggle-pass:hover {
        color: #872F35;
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
        animation: hauteFadeIn 0.25s ease forwards;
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
        animation: hautePopUp 0.28s cubic-bezier(0.16, 1, 0.3, 1) forwards;
    }
    .haute-modal-close {
        position: absolute;
        top: 14px;
        right: 16px;
        width: 30px;
        height: 30px;
        border-radius: 50%;
        border: 1px solid #E8DDD0;
        background: #FFFFFF;
        color: #6E5A52;
        font-size: 18px;
        line-height: 1;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        cursor: pointer;
    }
    .haute-modal-close:hover {
        background: #872F35;
        color: #FFFFFF;
        border-color: #872F35;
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
        text-transform: uppercase;
        cursor: pointer;
        box-shadow: 0 6px 16px rgba(135, 47, 53, 0.25);
    }
    .haute-modal-ok:hover {
        background-color: #6E2328;
    }
    @keyframes hauteFadeIn { from { opacity: 0; } to { opacity: 1; } }
    @keyframes hautePopUp { from { opacity: 0; transform: translateY(14px) scale(0.96); } to { opacity: 1; transform: translateY(0) scale(1); } }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlNotifyModal" runat="server" Visible="false">
        <div id="hauteNotifyBackdrop" class="haute-modal-backdrop" onclick="if(event.target === this) closeHauteNotifyModal();">
            <div class="haute-modal-card">
                <button type="button" class="haute-modal-close" aria-label="Đóng" onclick="closeHauteNotifyModal()">&times;</button>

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
                <div class="haute-modal-title">
                    <asp:Literal ID="litModalTitle" runat="server">Thông Báo</asp:Literal>
                </div>
                <div class="haute-modal-divider"></div>
                <div class="haute-modal-msg">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </div>

                <button type="button" class="haute-modal-ok" onclick="closeHauteNotifyModal()">ĐÃ HIỂU</button>
            </div>
        </div>
    </asp:Panel>

    <section class="auth-page-wrap">
        <div class="container">
            <div class="auth-card">
                <div class="text-center" style="margin-bottom: 10px;">
                    <img src="<%= ResolveUrl("~/Content/images/logo.png") %>" alt="Logo" style="width: 55px; height: 55px;" class="rounded-circle mb-1" />
                    <h2 class="auth-title mb-1">Chào Mừng Trở Lại</h2>
                    <p class="text-muted mb-0" style="font-size: 13.5px;">
                        Đăng nhập để đặt hoa tươi, tích lũy điểm và theo dõi đơn hàng
                    </p>
                </div>

                <div style="margin-bottom: 8px;">
                    <label class="form-label fw-bold mb-1" style="font-size: 13px;">Số điện thoại hoặc Email</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại hoặc email"></asp:TextBox>
                </div>

                <div style="margin-bottom: 8px;">
                    <div class="d-flex justify-content-between align-items-center mb-1">
                        <label class="form-label fw-bold mb-0" style="font-size: 13px;">Mật khẩu</label>
                        <a href="<%= ResolveUrl("~/Account/ForgotPassword.aspx") %>" style="font-size: 12px; color: #872F35; font-weight: 600; text-decoration: none;">Quên mật khẩu?</a>
                    </div>
                    <div class="password-wrapper">
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••"></asp:TextBox>
                        <button type="button" class="btn-toggle-pass" onclick="toggleLoginPassword()" aria-label="Hiện hoặc ẩn mật khẩu">
                            <svg id="iconEyeShow" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                            <svg id="iconEyeHide" style="display:none;" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/>
                            </svg>
                        </button>
                    </div>

                </div>

                <div class="d-flex align-items-center" style="margin-bottom: 10px;">
                    <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="custom-asp-checkbox" />
                    <label for="<%= chkRememberMe.ClientID %>" class="text-muted mb-0" style="font-size: 13px; cursor: pointer;">Ghi nhớ phiên đăng nhập</label>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="ĐĂNG NHẬP" CssClass="btn btn-dark w-100 py-2 mb-1" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 1px;" OnClick="btnLogin_Click" />

                <div class="position-relative text-center" style="margin: 10px 0;">
                    <hr class="m-0" />
                    <span class="position-absolute top-50 start-50 translate-middle px-3 bg-white text-muted" style="font-size: 12px;">HOẶC</span>
                </div>

                <div id="g_id_onload"
                     data-client_id="765441723619-uinadd7j8f8tomt38399p5gcdafdtmcs.apps.googleusercontent.com"
                     data-context="signin"
                     data-ux_mode="popup"
                     data-callback="handleCredentialResponse"
                     data-auto_select="false"
                     data-auto_prompt="false"
                     data-use_fedcm_for_prompt="false"
                     data-itp_support="true">
                </div>
                <div class="d-flex justify-content-center mb-1">
                    <div class="g_id_signin"
                         data-type="standard"
                         data-shape="pill"
                         data-theme="outline"
                         data-text="signin_with"
                         data-size="large"
                         data-logo_alignment="left">
                    </div>
                </div>
               
                <div class="text-center" style="font-size: 13.5px; margin-top: 6px;">
                    Chưa có tài khoản? 
                    <a href="<%= ResolveUrl("~/Account/Register.aspx") %>" style="color: #872F35; font-weight: 600; text-decoration: none;">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </section>

    <asp:HiddenField ID="hfGoogleToken" runat="server" />
    <asp:Button ID="btnGoogleCallback" runat="server" style="display:none;" OnClick="btnGoogleCallback_Click" />

    <script>
        //@ts-nocheck

        function closeHauteNotifyModal() {
            var modal = document.getElementById('hauteNotifyBackdrop');
            if (modal) modal.style.display = 'none';
        }
        function toggleLoginPassword() {
            var input = document.getElementById('<%= txtPassword.ClientID %>');
            var eyeShow = document.getElementById('iconEyeShow');
            var eyeHide = document.getElementById('iconEyeHide');
            if (!input) return;
            if (input.type === 'password') {
                input.type = 'text';
                eyeShow.style.display = 'none';
                eyeHide.style.display = 'inline';
            } else {
                input.type = 'password';
                eyeShow.style.display = 'inline';
                eyeHide.style.display = 'none';
            }
        }
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') closeHauteNotifyModal();
        });
        function handleCredentialResponse(response) {
            if (response && response.credential) {
                document.getElementById('<%= hfGoogleToken.ClientID %>').value = response.credential;
        __doPostBack('<%= btnGoogleCallback.UniqueID %>', '');
    }
}
</script>
</asp:Content>