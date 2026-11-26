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
            background: #FDF1F0;
            border: 1px solid #D98A8A;
            color: #9E2A2B;
            display: flex;
            align-items: center;
            justify-content: center;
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
                <div class="haute-modal-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                    </svg>
                </div>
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
                <div class="text-center mb-4">
                    <span class="text-uppercase d-block mb-1" style="font-size: 11px; font-weight: 700; letter-spacing: 2px; color: #9C7228;">
                        HAUTE MEMBERSHIP
                    </span>
                    <h2 class="serif-title" style="font-size: 28px; color: #2A1B14;">Tạo Tài Khoản Mới</h2>
                    <p class="text-muted" style="font-size: 13.5px;">
                        Gia nhập vườn hoa HAUTE để nhận voucher 10% và tích điểm thành viên
                    </p>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên của bạn <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Lê Thảo My"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại (dùng đăng nhập) <span class="text-danger">*</span></label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Ví dụ: 0901234567"></asp:TextBox>
                </div>

                <div class="mb-3">
                    <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ Email (nhận mã OTP &amp; khôi phục mật khẩu) <span class="text-danger">*</span></label>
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

                <asp:Button ID="btnGetOtp" runat="server" Text="GỬI MÃ OTP QUA EMAIL" CssClass="btn btn-dark w-100 py-2 mb-3" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 0.5px;" OnClick="btnGetOtp_Click" />

                <div class="text-center mt-3" style="font-size: 13.5px;">
                    Đã có tài khoản? 
                    <a href="<%= ResolveUrl("~/Account/Login.aspx") %>" style="color: #872F35; font-weight: 600; text-decoration: none;">Đăng nhập tại đây</a>
                </div>
            </div>
        </div>
    </section>

    <!-- MODAL NHẬP MÃ OTP GỬI QUA GMAIL -->
    <div class="modal fade" id="modalOtpEmail" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 24px; border: 1px solid #D1B073; box-shadow: 0 16px 48px rgba(42, 27, 20, 0.16);">
                <div class="modal-header border-0 pb-0">
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Đóng"></button>
                </div>
                <div class="modal-body text-center px-4 pb-5 pt-2">
                    <div class="otp-icon-badge">
                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M0 4a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V4Zm2-1a1 1 0 0 0-1 1v.217l7 4.2 7-4.2V4a1 1 0 0 0-1-1H2Zm13 2.383-4.708 2.825L15 11.105V5.383Zm-.034 6.876-5.64-3.471L8 9.583l-1.326-.795-5.64 3.47A1 1 0 0 0 2 13h12a1 1 0 0 0 .966-.741ZM1 11.105l4.708-2.897L1 5.383v5.722Z"/>
                        </svg>
                    </div>
                    <h5 class="serif-title mb-2" style="color: #2A1B14; font-size: 22px;">Xác Thực Địa Chỉ Email</h5>
                    <p class="text-muted mb-3" style="font-size: 13.5px; line-height: 1.5;">
                        Mã OTP gồm 6 chữ số đã được gửi tới hộp thư<br/>
                        <strong style="color: #872F35;"><%= txtEmail.Text.Trim() %></strong>
                    </p>

                    <asp:Panel ID="pnlOtpError" runat="server" Visible="false" CssClass="p-2 mb-3 rounded-3" style="background: #FDF1F0; border: 1px solid #E5B5B5; color: #9E2A2B; font-size: 12.5px;">
                        <asp:Literal ID="litOtpError" runat="server"></asp:Literal>
                    </asp:Panel>

                    <div class="mb-4 text-start">
                        <label class="form-label fw-bold" style="font-size: 13px;">Nhập mã OTP từ hộp thư của bạn:</label>
                        <asp:TextBox ID="txtOtpInput" runat="server" CssClass="form-control text-center fw-bold" style="font-size: 22px; letter-spacing: 8px; border-radius: 12px;" MaxLength="6" inputmode="numeric" oninput="this.value = this.value.replace(/[^0-9]/g, '');" placeholder="••••••"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnConfirmOtp" runat="server" Text="XÁC NHẬN & HOÀN TẤT ĐĂNG KÝ" CssClass="btn btn-dark w-100 py-2 mb-2" style="background-color: #872F35; border: none; border-radius: 12px; font-weight: 600; letter-spacing: 0.5px;" OnClick="btnConfirmOtp_Click" />
                    <small class="text-muted d-block mt-2" style="font-size: 12px;">Không thấy thư? Vui lòng kiểm tra mục <em>Thư rác (Spam)</em>.</small>
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
function closeHauteNotifyModal() {
    var modal = document.getElementById('hauteNotifyBackdrop');
    if (modal) modal.style.display = 'none';
}
function openOtpModal() {
    function showModal() {
        var modalEl = document.getElementById('modalOtpEmail');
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