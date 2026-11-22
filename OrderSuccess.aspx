<%@ Page Title="Đặt Hoa Thành Công" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="OrderSuccess.aspx.cs" Inherits="HuynhTramFlowers.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .success-card {
            background-color: #FFFFFF;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 10px 40px rgba(42, 27, 20, 0.08);
            border: 1px solid #ECE5DE;
        }
        .success-icon-badge {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background-color: #FAF4EC;
            border: 1px solid #D1B073;
            color: #872F35;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 14px;
        }
        .order-step-bar {
            display: flex;
            justify-content: space-between;
            position: relative;
            margin: 30px 0;
        }
        .order-step-bar::before {
            content: '';
            position: absolute;
            top: 16px;
            left: 10%;
            right: 10%;
            height: 2px;
            background-color: #E2D9CF;
            z-index: 1;
        }
        .order-step-item {
            position: relative;
            z-index: 2;
            text-align: center;
        }
        .step-circle {
            width: 34px;
            height: 34px;
            border-radius: 50%;
            background-color: #E2D9CF;
            color: #FFFFFF;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 13px;
            margin-bottom: 8px;
        }
        .step-circle.active {
            background-color: #872F35;
            box-shadow: 0 0 0 4px #F4D6D0;
        }
        .vietqr-box {
            background-color: #FFFDF9;
            border: 1px dashed #C9A961;
            border-radius: 16px;
            padding: 24px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container" style="max-width: 820px;">
            <div class="success-card text-center">
                <div class="success-icon-badge">
                    <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12"/>
                    </svg>
                </div>
                <h2 class="serif-title mb-2" style="font-size: 2.2rem; color: #7A3B3B;">Đặt Hoa Tươi Thành Công!</h2>
                <p class="text-muted" style="font-size: 14px;">
                    Cảm ơn bạn đã trao gửi niềm tin tại <strong>HAUTE Flowers</strong>. Nghệ nhân đang chuẩn bị những cành hoa tươi thắm nhất cho bạn.
                </p>

                <div class="d-inline-block px-4 py-2 rounded-pill my-2" style="background-color: #F8F5F0; border: 1px solid #D1B073;">
                    <span class="text-muted small">MÃ ĐƠN HÀNG:</span> 
                    <strong class="fs-5 ms-1" style="color: #2A1B14;"><%= CurrentOrder.MaDonHangCode %></strong>
                </div>

                <div class="order-step-bar">
                    <div class="order-step-item">
                        <div class="step-circle active">✓</div>
                        <div class="small fw-bold" style="color: #872F35;">Chờ xác nhận</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">2</div>
                        <div class="small text-muted">Đang cắm hoa</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">3</div>
                        <div class="small text-muted">Đang giao hoa</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">4</div>
                        <div class="small text-muted">Hoàn tất</div>
                    </div>
                </div>

                <% if (CurrentOrder.PhuongThucThanhToan == "ChuyenKhoanQR") { %>
                    <div class="vietqr-box text-start my-4">
                        <div class="row align-items-center g-4">
                            <div class="col-12 col-md-5 text-center">
                                <img src='<%= VietQRImageUrl %>' alt="Mã VietQR BIDV" style="width: 220px; max-width: 100%; border-radius: 12px; box-shadow: 0 4px 15px rgba(0,0,0,0.08);" />
                                <small class="text-muted d-block mt-2">Mở app Ngân hàng để quét QR</small>
                            </div>
                            <div class="col-12 col-md-7">
                                <h5 class="serif-title mb-2" style="color: #7A3B3B;">Chuyển Khoản Nhanh Qua VietQR</h5>
                                <p style="font-size: 13px; color: #5E4D48;" class="mb-3">
                                    Vui lòng quét mã QR bên cạnh hoặc chuyển khoản theo thông tin:
                                </p>
                                <ul class="list-unstyled mb-0" style="font-size: 13px; line-height: 2;">
                                    <li>Ngân hàng: <strong>BIDV (Ngân hàng TMCP Đầu tư và Phát triển Việt Nam)</strong></li>
                                    <li>Số tài khoản: <strong class="text-danger fs-6">0379226372</strong></li>
                                    <li>Chủ tài khoản: <strong>PHAM HUYNH TRAM</strong></li>
                                    <li>Số tiền: <strong class="text-danger fs-6"><%= string.Format("{0:#,##0} đ", CurrentOrder.TongThanhToan) %></strong></li>
                                    <li>Nội dung chuyển khoản: <strong class="text-primary"><%= CurrentOrder.MaDonHangCode %></strong></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                <% } %>

                <div class="text-start p-4 rounded-3 my-4" style="background-color: #FDFBF8; border: 1px solid #ECE5DE;">
                    <h5 class="fw-bold mb-3" style="font-size: 15px; color: #2A1B14;">Chi Tiết Đơn Hàng</h5>
                    
                    <div class="row g-2 mb-3" style="font-size: 13.5px;">
                        <div class="col-sm-6">Người nhận: <strong><%= CurrentOrder.HoTenNguoiNhan %></strong> (<%= CurrentOrder.SoDienThoaiNguoiNhan %>)</div>
                        <div class="col-sm-6">Thời gian giao: <strong><%= CurrentOrder.NgayGiaoHang.ToString("dd/MM/yyyy") %> (<%= CurrentOrder.GioGiaoHang %>)</strong></div>
                        <div class="col-12">Địa chỉ giao: <strong><%= CurrentOrder.DiaChiGiaoHang %></strong></div>
                        <% if (!string.IsNullOrEmpty(CurrentOrder.LoiNhanThiep)) { %>
                            <div class="col-12">Lời nhắn thiệp: <em>"<%= CurrentOrder.LoiNhanThiep %>"</em></div>
                        <% } %>
                    </div>

                    <table class="table table-sm" style="font-size: 13px;">
                        <thead>
                            <tr class="text-muted">
                                <th>Bó hoa</th>
                                <th class="text-center">Số lượng</th>
                                <th class="text-end">Đơn giá</th>
                                <th class="text-end">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptItems" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><%# Eval("TenBoHoa") %></td>
                                        <td class="text-center"><%# Eval("SoLuong") %></td>
                                        <td class="text-end"><%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></td>
                                        <td class="text-end fw-bold"><%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                            <tr>
                                <td colspan="3" class="text-end text-muted">Phí giao hoa:</td>
                                <td class="text-end"><%= string.Format("{0:#,##0} đ", CurrentOrder.PhiGiaoHang) %></td>
                            </tr>
                            <% if (CurrentOrder.SoTienGiam > 0) { %>
                                <tr>
                                    <td colspan="3" class="text-end text-success">Giảm giá voucher:</td>
                                    <td class="text-end text-success">-<%= string.Format("{0:#,##0} đ", CurrentOrder.SoTienGiam) %></td>
                                </tr>
                            <% } %>
                            <tr class="fs-6">
                                <td colspan="3" class="text-end fw-bold">Tổng thanh toán:</td>
                                <td class="text-end fw-bold text-danger"><%= string.Format("{0:#,##0} đ", CurrentOrder.TongThanhToan) %></td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="d-flex justify-content-center gap-3">
                    <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-outline-dark px-4 py-2" style="border-radius: 12px; font-size: 13px;">
                        ← Về trang chủ
                    </a>
                    <a href="<%= ResolveUrl("~/Account/Orders.aspx") %>" class="btn btn-dark px-4 py-2" style="background-color: #872F35; border: none; border-radius: 12px; font-size: 13px;">
                        Xem lịch sử đơn hàng
                    </a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>