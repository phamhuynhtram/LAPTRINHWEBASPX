<%@ Page Title="Đăng Nhập" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="HuynhTramFlowers.Account.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Google Identity Services Library -->
    <script src="https://accounts.google.com/gsi/client" async defer></script>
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
        .auth-title {
            font-family: var(--font-heading);
            font-size: 28px;
            color: #2A1B14;
            font-weight: 700;
        }
        .quick-fill-btn {
            font-size: 11.5px;
            padding: 4px 10px;
            border-radius: 12px;
            background-color: #F8F5F0;
            border: 1px solid #D1B073;
            color: #7A3B3B;
            cursor: pointer;
            transition: all 0.2s;
        }
        .quick-fill-btn:hover {
            background-color: #7A3B3B;
            color: #FFFFFF;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <div class="auth-card">
                <div class="text-center mb-4">
                    <img src="<%= ResolveUrl("~/Content/images/logo.png") %>" alt="Logo" style="width: 55px; height: 55px;" class="rounded-circle mb-2" />
                    <h2 class="auth-title">Chào Mừng Trở Lại</h2>
                    <p class="text-muted" style="font-size: 13.5px;">
                        Đăng nhập để đặt hoa tươi, tích lũy điểm và theo dõi đơn hàng
                    </p>
                </div>

                <!-- Error / Info Alert -->
                <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger py-2 mb-3" style="font-size: 13px; border-radius: 10px;">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </asp:Panel>

                <!-- Phone & Password Form -->
                <div class="mb-3">
                    <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Ví dụ: 0379226372"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <div class="d-flex justify-content-between align-items-center">
                        <label class="form-label fw-bold" style="font-size: 13px;">Mật khẩu</label>
                        <a href="javascript:void(0)" onclick="forgotPasswordDemo()" style="font-size: 12px; color: #872F35;">Quên mật khẩu?</a>
                    </div>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="••••••••"></asp:TextBox>
                </div>

                <div class="mb-4 form-check">
                    <asp:CheckBox ID="chkRememberMe" runat="server" CssClass="form-check-input" />
                    <label class="form-check-label text-muted" style="font-size: 13px;">Ghi nhớ phiên đăng nhập</label>
                </div>

                <asp:Button ID="btnLogin" runat="server" Text="ĐĂNG NHẬP" CssClass="btn btn-dark w-100 py-2 mb-3" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 1px;" OnClick="btnLogin_Click" />

                <!-- Google OAuth 2.0 Sign-In Section -->
                <div class="position-relative text-center my-4">
                    <hr class="m-0" />
                    <span class="position-absolute top-50 start-50 translate-middle px-3 bg-white text-muted" style="font-size: 12px;">HOẶC</span>
                </div>

                <!-- Google Identity Services Button Container -->
                <div id="g_id_onload"
                     data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"
                     data-callback="handleCredentialResponse"
                     data-auto_prompt="false">
                </div>
                <div class="d-flex justify-content-center mb-3">
                    <div class="g_id_signin" data-type="standard" data-shape="pill" data-theme="outline" data-text="signin_with" data-size="large"></div>
                </div>

                <!-- Demo Google Login Button (Nút giả lập kiểm thử tức thì không cần ClientId thật) -->
                <asp:Button ID="btnDemoGoogle" runat="server" Text="🌐 Đăng nhập nhanh Google Demo" CssClass="btn btn-sm btn-outline-secondary w-100 py-2 mb-3" style="border-radius: 12px; font-size: 12.5px;" OnClick="btnDemoGoogle_Click" />

                <!-- Quick Test Fill Buttons (Cho Hội đồng chấm đồ án) -->
                <div class="p-3 rounded-3 mt-3" style="background-color: #F8F5F0; border: 1px dashed #D1B073;">
                    <div class="fw-bold mb-2" style="font-size: 11.5px; color: #7A3B3B;">⚡ Tài khoản mẫu phục vụ chấm thi:</div>
                    <div class="d-flex flex-wrap gap-2">
                        <button type="button" class="quick-fill-btn" onclick="fillAccount('0379226372', 'Admin@123')">
                            👑 Admin (Huỳnh Trâm)
                        </button>
                        <button type="button" class="quick-fill-btn" onclick="fillAccount('0901234567', 'Khach@123')">
                            🛍️ Khách 1 (Thảo My)
                        </button>
                        <button type="button" class="quick-fill-btn" onclick="fillAccount('0918765432', 'Khach@123')">
                            💐 Khách 2 (Minh Khoa)
                        </button>
                    </div>
                </div>

                <div class="text-center mt-4" style="font-size: 13.5px;">
                    Chưa có tài khoản? 
                    <a href="<%= ResolveUrl("~/Account/Register.aspx") %>" style="color: #872F35; font-weight: 600;">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </section>

    <!-- Hidden input để nhận Google JWT Token từ JS client -->
    <asp:HiddenField ID="hfGoogleToken" runat="server" />
    <asp:Button ID="btnGoogleCallback" runat="server" style="display:none;" OnClick="btnGoogleCallback_Click" />

    <script>
        function fillAccount(phone, pass) {
            document.getElementById('<%= txtPhone.ClientID %>').value = phone;
            document.getElementById('<%= txtPassword.ClientID %>').value = pass;
        }

        function forgotPasswordDemo() {
            showToast('Mã OTP khôi phục mật khẩu giả lập đã gửi tới số của bạn: 886921');
        }

        function handleCredentialResponse(response) {
            document.getElementById('<%= hfGoogleToken.ClientID %>').value = response.credential;
            document.getElementById('<%= btnGoogleCallback.ClientID %>').click();
        }
    </script>
</asp:Content>
