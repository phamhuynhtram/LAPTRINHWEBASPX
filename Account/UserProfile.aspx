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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <h2 class="serif-title mb-4" style="color: #2A1B14;">Hồ Sơ & Tài Khoản Cá Nhân</h2>

            <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert alert-success py-2 mb-3">
                <asp:Literal ID="litMsg" runat="server"></asp:Literal>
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
                            <a href="<%= ResolveUrl("~/Account/Orders.aspx") %>" class="btn btn-outline-dark btn-sm py-2" style="border-radius: 10px; font-weight: 500;">
                                Lịch sử đơn hàng
                            </a>
                            <a href="<%= ResolveUrl("~/Account/Wishlist.aspx") %>" class="btn btn-outline-secondary btn-sm py-2" style="border-radius: 10px; font-weight: 500;">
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
                                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" ReadOnly="true" style="background-color: #F8F5F0;"></asp:TextBox>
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