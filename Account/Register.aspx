<%@ Page Title="Đăng Ký Tài Khoản" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="HuynhTramFlowers.Account.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-card {
            background-color: #FFFFFF;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 10px 40px rgba(42, 27, 20, 0.08);
            border: 1px solid #ECE5DE;
            max-width: 520px;
            margin: 0 auto;
        }
        .otp-icon-badge {
            width: 56px;
            height: 56px;
            border-radius: 50%;
            background-color: #FAF5F0;
            border: 1px solid #E5D5C3;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <div class="auth-card">
                <div class="text-center mb-4">
                    <span class="text-uppercase d-block mb-1" style="font-size: 11px; font-weight: 700; letter-spacing: 2px; color: #9C7228;">
                        HAUTE MEMBERSHIP
                    </span>
                    <h2 class="serif-title" style="font-size: 28px; color: #2A1B14;">Tạo Tài Khoản Mới</h2>
                    <p class="text-muted" style="font-size: 13.5px;">
                        Gia nhập vườn hoa HAUTE để nhận voucher 10% và tích điểm thành viên
                    </p>
                </div>

                <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert alert-danger py-2 mb-3" style="font-size: 13px; border-radius: 10px;">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </asp:Panel>

                <!-- Step 1: Form thông tin -->
                <div id="stepForm">
                    <div class="mb-3">
                        <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên của bạn <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Lê Thảo My"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại (dùng đăng nhập) <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Ví dụ: 0901234567"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ email (tùy chọn)</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="email@gmail.com"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ nhận hoa tại Đồng Tháp</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Số nhà, đường, Phường/Xã..."></asp:TextBox>
                    </div>

                    <div class="row g-2 mb-4">
                        <div class="col-6">
                            <label class="form-label fw-bold" style="font-size: 13px;">Mật khẩu <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Tối thiểu 6 ký tự"></asp:TextBox>
                        </div>
                        <div class="col-6">
                            <label class="form-label fw-bold" style="font-size: 13px;">Xác nhận mật khẩu <span class="text-danger">*</span></label>
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Nhập lại mật khẩu"></asp:TextBox>
                        </div>
                    </div>

                    <asp:Button ID="btnGetOtp" runat="server" Text="GỬI MÃ OTP XÁC THỰC" CssClass="btn btn-dark w-100 py-2 mb-3" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 0.5px;" OnClick="btnGetOtp_Click" />
                </div>

                <div class="text-center mt-3" style="font-size: 13.5px;">
                    Đã có tài khoản? 
                    <a href="<%= ResolveUrl("~/Account/Login.aspx") %>" style="color: #872F35; font-weight: 600; text-decoration: none;">Đăng nhập tại đây</a>
                </div>
            </div>
        </div>
    </section>

    <!-- MODAL MÔ PHỎNG OTP TRÊN MÀN HÌNH -->
    <div class="modal fade" id="modalOtpSimulation" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 24px; border: 1px solid #D1B073; box-shadow: 0 16px 48px rgba(42, 27, 20, 0.16);">
                <div class="modal-body text-center p-4 p-md-5">
                    <div class="otp-icon-badge">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M11 1a1 1 0 0 1 1 1v12a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1h6zM5 0a2 2 0 0 0-2 2v12a2 2 0 0 0 2 2h6a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H5z"/>
                            <path d="M8 14a1 1 0 1 0 0-2 1 1 0 0 0 0 2z"/>
                        </svg>
                    </div>
                    <h5 class="serif-title mb-2" style="color: #2A1B14; font-size: 22px;">Xác Thực Số Điện Thoại</h5>
                    <p class="text-muted mb-3" style="font-size: 13px;">
                        Hệ thống mô phỏng tin nhắn SMS gửi mã OTP đến số <strong><%= txtPhone.Text.Trim() %></strong>
                    </p>

                    <asp:Panel ID="pnlOtpError" runat="server" Visible="false" CssClass="alert alert-danger py-2 mb-3 text-start" style="font-size: 12.5px; border-radius: 10px;">
                        <asp:Literal ID="litOtpError" runat="server"></asp:Literal>
                    </asp:Panel>

                    <!-- Khối hiển thị mã OTP mô phỏng -->
                    <div class="p-3 my-3 rounded-3" style="background-color: #FAF6F0; border: 1px dashed #C9A961;">
                        <small class="text-muted d-block mb-1" style="font-size: 11px; letter-spacing: 1px;">MÃ OTP XÁC THỰC CỦA BẠN</small>
                        <span id="lblDisplayOtp" class="fw-bold" style="font-size: 28px; letter-spacing: 6px; color: #872F35;">
                            <%= SimulatedOtp %>
                        </span>
                    </div>

                    <div class="mb-4 text-start">
                        <label class="form-label fw-bold" style="font-size: 13px;">Nhập 6 số OTP ở trên:</label>
                        <asp:TextBox ID="txtOtpInput" runat="server" CssClass="form-control text-center fw-bold" style="font-size: 20px; letter-spacing: 6px; border-radius: 12px;" MaxLength="6" inputmode="numeric" oninput="this.value = this.value.replace(/[^0-9]/g, '');" placeholder="••••••"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnConfirmOtp" runat="server" Text="HOÀN TẤT ĐĂNG KÝ" CssClass="btn btn-dark w-100 py-2" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 0.5px;" OnClick="btnConfirmOtp_Click" />
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
        function openOtpModal() {
            function showModal() {
                var modalEl = document.getElementById('modalOtpSimulation');
                if (!modalEl || typeof bootstrap === 'undefined') return;
                var modal = bootstrap.Modal.getOrCreateInstance(modalEl);
                modal.show();
            }

            if (document.readyState === 'complete' && typeof bootstrap !== 'undefined') {
                showModal();
            } else {
                window.addEventListener('load', showModal);
            }
        }
    </script>
</asp:Content>