<%@ Page Title="Hồ Sơ Cá Nhân" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="UserProfile.aspx.cs" Inherits="HuynhTramFlowers.Account.UserProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-card {
            background-color: #FFFFFF;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 4px 20px rgba(42, 27, 20, 0.05);
            border: 1px solid #ECE5DE;
        }
        .vip-badge-card {
            background: linear-gradient(135deg, #2A1B14 0%, #4D3328 100%);
            color: #FFFFFF;
            border-radius: 20px;
            padding: 24px;
            position: relative;
            overflow: hidden;
            border: 1px solid #C9A961;
        }
        .haute-profile-alert {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF3E8 100%);
            border: 1px solid #C9A961;
            border-radius: 14px;
            padding: 14px 20px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 8px 24px rgba(42, 27, 20, 0.06);
            color: #2A1B14;
            font-size: 14px;
            font-weight: 500;
        }
        .haute-profile-alert-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .haute-profile-alert-icon {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background-color: #F9F2E7;
            border: 1px solid #C9A961;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .haute-profile-alert-icon .icon-error {
            display: none;
        }
        .haute-msg-error .haute-profile-alert {
            background: linear-gradient(180deg, #FFFDFB 0%, #FDF1F0 100%);
            border-color: #D98A8A;
            color: #7A1F20;
        }
        .haute-msg-error .haute-profile-alert-icon {
            background-color: #FDF1F0;
            border-color: #D98A8A;
            color: #9E2A2B;
        }
        .haute-msg-error .haute-profile-alert-icon .icon-success {
            display: none;
        }
        .haute-msg-error .haute-profile-alert-icon .icon-error {
            display: block;
        }
        .haute-profile-alert-close {
            border: none;
            background: transparent;
            color: #7A6A63;
            font-size: 20px;
            line-height: 1;
            cursor: pointer;
            padding: 0 4px;
        }
        .haute-profile-alert-close:hover {
            color: #872F35;
        }
        .btn-profile-nav {
            border: 1px solid #2A1B14;
            color: #2A1B14;
            background-color: #FFFFFF;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.2s ease;
        }
        .btn-profile-nav:hover {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <h2 class="serif-title mb-4" style="color: #2A1B14;">Hồ Sơ & Tài Khoản Cá Nhân</h2>

            <asp:Panel ID="pnlMsg" runat="server" Visible="false">
                <div id="hauteProfileAlert" class="haute-profile-alert">
                    <div class="haute-profile-alert-left">
                        <span class="haute-profile-alert-icon">
                            <svg class="icon-success" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="20 6 9 17 4 12" />
                            </svg>
                            <svg class="icon-error" xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                            </svg>
                        </span>
                        <span><asp:Literal ID="litMsg" runat="server"></asp:Literal></span>
                    </div>
                    <button type="button" class="haute-profile-alert-close" aria-label="Đóng" onclick="document.getElementById('hauteProfileAlert').style.display='none';">&times;</button>
                </div>
            </asp:Panel>

            <div class="row g-4">
                <div class="col-12 col-lg-4">
                    <div class="vip-badge-card mb-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <span class="text-uppercase" style="font-size: 11px; letter-spacing: 2px; color: #C9A961;">HUYNHTRAM VIP CLUB</span>
                            <span style="font-size: 18px; color: #C9A961;">👑</span>
                        </div>
                        <h4 class="fw-bold mb-1" style="color: #FFFFFF !important;"><asp:Literal ID="litVipName" runat="server"></asp:Literal></h4>
                        <div style="font-size: 13px; color: #EAE0D5; opacity: 0.9;" class="mb-3"><asp:Literal ID="litVipPhone" runat="server"></asp:Literal></div>
                        <div class="d-flex justify-content-between align-items-end pt-3 border-top border-secondary">
                            <div>
                                <small style="font-size: 11px; color: #EAE0D5; opacity: 0.75;">ĐIỂM TÍCH LŨY</small>
                                <div class="fw-bold fs-4 text-warning"><asp:Literal ID="litVipPoints" runat="server">0</asp:Literal> điểm</div>
                            </div>
                            <span class="badge" style="background-color: #C9A961; color: #2A1B14; font-size: 11px;">HẠNG HOA SEN VÀNG</span>
                        </div>
                    </div>

                    <div class="profile-card text-center">
                        <asp:Image ID="imgProfileAvatar" referrerpolicy="no-referrer" runat="server" CssClass="rounded-circle mb-3 mx-auto"
                            style="width: 80px; height: 80px; object-fit: cover; border: 2px solid #C9A961;" Visible="false" />
                        <asp:Panel ID="pnlProfileInitials" runat="server" CssClass="rounded-circle mb-3 mx-auto d-flex align-items-center justify-content-center"
                            style="width: 80px; height: 80px; background-color: #2A1B14; color: #C9A961; border: 2px solid #C9A961; font-size: 30px; font-weight: 700;">
                            <asp:Literal ID="litProfileInitial" runat="server">U</asp:Literal>
                        </asp:Panel>

                        <h5 class="fw-bold mb-1"><asp:Literal ID="litSidebarName" runat="server"></asp:Literal></h5>
                        <p class="text-muted small mb-3">Thành viên thân thiết</p>
                        <div class="d-grid gap-2">
                            <a href="<%= ResolveUrl("~/Account/Orders.aspx") %>" class="btn btn-profile-nav btn-sm py-2">
                                Lịch sử đơn hàng
                            </a>
                            <a href="<%= ResolveUrl("~/Account/Wishlist.aspx") %>" class="btn btn-profile-nav btn-sm py-2">
                                Bó hoa yêu thích
                            </a>
                        </div>
                    </div>
                </div>

                <div class="col-12 col-lg-8">
                    <div class="profile-card mb-4">
                        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">Thông Tin Cá Nhân</h5>
                        <div class="row g-3">
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Họ và tên</label>
                                <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Số điện thoại</label>
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Nhập số điện thoại"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-6">
                                <label class="form-label fw-bold" style="font-size: 13px;">Địa chỉ giao hoa mặc định</label>
                                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="text-end mt-4">
                            <asp:Button ID="btnSaveProfile" runat="server" Text="Lưu Thay Đổi" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none; border-radius: 10px;" OnClick="btnSaveProfile_Click" />
                        </div>
                    </div>

                    <div class="profile-card">
                        <h5 class="fw-bold mb-3" style="color: #7A3B3B;">Đổi Mật Khẩu</h5>
                        <div class="row g-3">
                            <div class="col-12 col-md-4">
                                <label class="form-label fw-bold" style="font-size: 13px;">Mật khẩu hiện tại</label>
                                <asp:TextBox ID="txtOldPass" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="form-label fw-bold" style="font-size: 13px;">Mật khẩu mới</label>
                                <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-12 col-md-4">
                                <label class="form-label fw-bold" style="font-size: 13px;">Xác nhận lại</label>
                                <asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="text-end mt-4">
                            <asp:Button ID="btnChangePassword" runat="server" Text="Cập Nhật Mật Khẩu" CssClass="btn btn-outline-dark px-4" style="border-radius: 10px;" OnClick="btnChangePassword_Click" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>