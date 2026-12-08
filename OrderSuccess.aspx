<%@ Page Title="Đặt Hoa Thành Công" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="OrderSuccess.aspx.cs" Inherits="HuynhTramFlowers.OrderSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .success-card {
            background: linear-gradient(180deg, #FFFFFF 0%, #FFFDF9 100%);
            border-radius: 28px;
            padding: 48px 42px;
            box-shadow: 0 20px 60px rgba(42, 27, 20, 0.06);
            border: 1px solid #E5D7C3;
            position: relative;
        }
        .haute-atelier-seal {
            position: relative;
            width: 86px;
            height: 86px;
            margin: 0 auto 18px;
            border-radius: 50%;
            background: radial-gradient(circle at 30% 30%, #FFFDF9 0%, #F7EFE3 100%);
            border: 1px solid #C9A961;
            box-shadow: 0 10px 25px rgba(135, 47, 53, 0.08), inset 0 0 0 5px #FFFDF9, inset 0 0 0 6px rgba(201, 169, 97, 0.45);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #872F35;
        }
        .haute-eyebrow {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 2.8px;
            text-transform: uppercase;
            color: #9C7228;
            margin-bottom: 6px;
        }
        .haute-divider {
            width: 56px;
            height: 1px;
            background: linear-gradient(90deg, transparent, #C9A961, transparent);
            margin: 14px auto 18px;
        }
        .order-code-pill {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 9px 24px;
            border-radius: 50px;
            background-color: #FAF5EE;
            border: 1px solid #D8C092;
            margin: 8px 0 14px;
        }
        .order-step-bar {
            display: flex;
            justify-content: space-between;
            position: relative;
            margin: 34px auto 38px;
            max-width: 620px;
        }
        .order-step-bar::before {
            content: '';
            position: absolute;
            top: 18px;
            left: 12%;
            right: 12%;
            height: 1px;
            background-color: #DFD3C3;
            z-index: 1;
        }
        .order-step-item {
            position: relative;
            z-index: 2;
            text-align: center;
            width: 25%;
        }
        .step-circle {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background-color: #FAF6F0;
            border: 1px solid #D8C8B4;
            color: #9A8A7E;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-family: 'Playfair Display', Georgia, serif;
            font-weight: 600;
            font-size: 13px;
            margin-bottom: 9px;
        }
        .step-circle.active {
            background-color: #872F35;
            border-color: #872F35;
            color: #FFFFFF;
            box-shadow: 0 0 0 5px #F7EBE8, 0 4px 12px rgba(135, 47, 53, 0.25);
        }
        .vietqr-box {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
            border: 1px solid #D8C092;
            border-radius: 20px;
            padding: 26px;
        }
        .order-summary-box {
            background-color: #FCF9F4;
            border: 1px solid #EAE0D2;
            border-radius: 20px;
            padding: 28px;
        }
        .gift-note-card {
            background-color: #FFFDF9;
            border: 1px solid #DFC9A1;
            border-radius: 14px;
            padding: 16px 20px;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
        }
        .gift-note-label {
            font-size: 10.5px;
            font-weight: 700;
            letter-spacing: 1.8px;
            text-transform: uppercase;
            color: #9C7228;
            display: block;
            margin-bottom: 4px;
        }
        .gift-note-text {
            font-style: normal;
            font-size: 14.5px;
            font-weight: 500;
            color: #2A1B14;
            line-height: 1.6;
            margin: 0;
        }
        .gift-note-wax {
            flex-shrink: 0;
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: radial-gradient(circle at 35% 35%, #A33B42 0%, #7A252B 100%);
            border: 1px solid #C9A961;
            box-shadow: 0 4px 10px rgba(135, 47, 53, 0.2);
            color: #F6E6C4;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            letter-spacing: 0.5px;
        }
        .florist-note-card {
            background-color: #FAF4EC;
            border: 1px dashed #D8C092;
            border-radius: 12px;
            padding: 12px 18px;
            margin-top: 8px;
            font-size: 13.5px;
            color: #4A3B35;
        }
        .btn-haute-outline {
            border: 1px solid #C9A961;
            color: #5E4338;
            background-color: #FFFFFF;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.4px;
            padding: 11px 24px;
            transition: all 0.2s ease;
        }
        .btn-haute-outline:hover {
            background-color: #FAF4EC;
            border-color: #872F35;
            color: #872F35;
        }
        .btn-haute-primary {
            background-color: #872F35;
            border: 1px solid #872F35;
            color: #FFFFFF;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.4px;
            padding: 11px 26px;
            box-shadow: 0 6px 18px rgba(135, 47, 53, 0.22);
            transition: all 0.2s ease;
        }
        .btn-haute-primary:hover {
            background-color: #6E2328;
            border-color: #6E2328;
            color: #FFFFFF;
            transform: translateY(-1px);
        }
        @media (max-width: 576px) {
            .success-card {
                padding: 32px 20px;
            }
            .gift-note-card {
                padding: 14px 16px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FAF6F0;">
        <div class="container" style="max-width: 820px;">
            <div class="success-card text-center">
                <div class="haute-atelier-seal">
                    <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 48 48" fill="none">
                        <path d="M24 38V23" stroke="#9C7228" stroke-width="1.4" stroke-linecap="round"/>
                        <path d="M24 31C19.5 31 16.5 28 16.5 24.5C20 24.5 23 26.8 24 31Z" stroke="#9C7228" stroke-width="1.3" stroke-linejoin="round"/>
                        <path d="M24 28C28.5 28 31.5 25 31.5 21.5C28 21.5 25 23.8 24 28Z" stroke="#9C7228" stroke-width="1.3" stroke-linejoin="round"/>
                        <path d="M24 10C26.8 10 29 12.2 29 15C29 18.2 26.6 20.5 24 21.5C21.4 20.5 19 18.2 19 15C19 12.2 21.2 10 24 10Z" stroke="#872F35" stroke-width="1.5" stroke-linejoin="round"/>
                        <path d="M19.3 14.2C17.2 14.5 15.8 16.3 16.2 18.4C16.6 20.5 19.2 21.8 24 21.8" stroke="#872F35" stroke-width="1.4" stroke-linecap="round"/>
                        <path d="M28.7 14.2C30.8 14.5 32.2 16.3 31.8 18.4C31.4 20.5 28.8 21.8 24 21.8" stroke="#872F35" stroke-width="1.4" stroke-linecap="round"/>
                        <circle cx="24" cy="15.5" r="1.3" fill="#C9A961"/>
                    </svg>
                </div>

                <div class="haute-eyebrow">HAUTE FLORAL ATELIER</div>
                <h2 class="serif-title mb-2" style="font-size: 2.15rem; color: #2A1B14; font-weight: 700;">Đặt Hoa Tươi Thành Công</h2>
                <div class="haute-divider"></div>
                <p class="text-muted mx-auto" style="font-size: 14px; max-width: 520px; line-height: 1.7;">
                    Cảm ơn quý khách đã tin chọn <strong>HAUTE Flowers</strong>. Nghệ nhân của chúng tôi đã tiếp nhận đơn và đang tuyển chọn những cành hoa tươi nguyên nhất cho tác phẩm của bạn.
                </p>

                <div class="order-code-pill">
                    <span class="text-muted" style="font-size: 11px; letter-spacing: 1.5px; font-weight: 600;">MÃ ĐƠN HÀNG</span>
                    <span style="color: #C9A961;">|</span>
                    <strong style="font-size: 16px; color: #7A3B3B; letter-spacing: 1px;"><%= CurrentOrder.MaDonHangCode %></strong>
                </div>

                <div class="order-step-bar">
                    <div class="order-step-item">
                        <div class="step-circle active">
                            <svg xmlns="http://www.w3.org/2000/svg" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">
                                <polyline points="20 6 9 17 4 12"/>
                            </svg>
                        </div>
                        <div class="small fw-bold" style="color: #872F35;">Chờ xác nhận</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">02</div>
                        <div class="small text-muted">Đang cắm hoa</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">03</div>
                        <div class="small text-muted">Đang giao hoa</div>
                    </div>
                    <div class="order-step-item">
                        <div class="step-circle">04</div>
                        <div class="small text-muted">Hoàn tất</div>
                    </div>
                </div>

                <% if (CurrentOrder.PhuongThucThanhToan == "ChuyenKhoanQR") { %>
                    <div class="vietqr-box text-start my-4">
                        <div class="row align-items-center g-4">
                            <div class="col-12 col-md-5 text-center">
                                <div class="p-2 bg-white d-inline-block rounded-4 shadow-sm" style="border: 1px solid #E6D8C5;">
                                    <img src='<%= VietQRImageUrl %>' alt="Mã VietQR BIDV" style="width: 205px; max-width: 100%; border-radius: 10px;" />
                                </div>
                                <small class="text-muted d-block mt-2" style="font-size: 12px;">Mở ứng dụng Ngân hàng để quét mã</small>
                            </div>
                            <div class="col-12 col-md-7">
                                <div class="haute-eyebrow" style="font-size: 10px;">THANH TOÁN CHUYỂN KHOẢN</div>
                                <h5 class="serif-title mb-2" style="color: #2A1B14; font-weight: 700;">Chuyển Khoản Nhanh Qua VietQR</h5>
                                <p style="font-size: 13px; color: #5E4D48;" class="mb-3">
                                    Vui lòng quét mã QR bên cạnh hoặc chuyển khoản theo thông tin bên dưới:
                                </p>
                                <ul class="list-unstyled mb-0" style="font-size: 13.5px; line-height: 2.1; color: #3D2E28;">
                                    <li>Ngân hàng: <strong>BIDV (TMCP Đầu tư và Phát triển Việt Nam)</strong></li>
                                    <li>Số tài khoản: <strong style="color: #872F35; font-size: 15px; letter-spacing: 0.5px;">0379226372</strong></li>
                                    <li>Chủ tài khoản: <strong>PHAM HUYNH TRAM</strong></li>
                                    <li>Số tiền: <strong style="color: #872F35; font-size: 15px;"><%= string.Format("{0:#,##0} đ", CurrentOrder.TongThanhToan) %></strong></li>
                                    <li>Nội dung CK: <strong style="color: #9C7228; letter-spacing: 0.5px;"><%= CurrentOrder.MaDonHangCode %></strong></li>
                                </ul>
                            </div>
                        </div>
                    </div>
                <% } %>

                <div class="order-summary-box text-start my-4">
                    <div class="d-flex justify-content-between align-items-center pb-2 mb-3" style="border-bottom: 1px solid #E6DCD0;">
                        <h5 class="serif-title fw-bold mb-0" style="font-size: 17px; color: #2A1B14;">Chi Tiết Đơn Hàng</h5>
                        <span class="text-muted" style="font-size: 12px;">HAUTE Flowers Cao Lãnh</span>
                    </div>
                    
                    <%
                        string rawAddr = (CurrentOrder.DiaChiGiaoHang ?? "").Replace("))", ")").Replace(" (", " - ").TrimEnd(')');
                        int shipNoteIdx = rawAddr.IndexOf(" - Nội ô");
                        if (shipNoteIdx == -1) shipNoteIdx = rawAddr.IndexOf(" - Ngoại ô");
                        if (shipNoteIdx == -1) shipNoteIdx = rawAddr.IndexOf(" - TP. Sa Đéc");
                        string cleanAddress = shipNoteIdx > 0 ? rawAddr.Substring(0, shipNoteIdx).Trim() : rawAddr;
                    %>
                    <div class="d-flex flex-column gap-2 mb-4" style="font-size: 13.5px; color: #2A1B14;">
                        <div class="d-flex flex-column flex-sm-row gap-1 gap-sm-3">
                            <span class="text-uppercase text-muted" style="min-width: 145px; font-size: 11px; letter-spacing: 1.2px; font-weight: 600; padding-top: 2px;">Người nhận</span>
                            <span><strong><%= CurrentOrder.HoTenNguoiNhan %></strong> - <%= CurrentOrder.SoDienThoaiNguoiNhan %></span>
                        </div>
                        <div class="d-flex flex-column flex-sm-row gap-1 gap-sm-3">
                            <span class="text-uppercase text-muted" style="min-width: 145px; font-size: 11px; letter-spacing: 1.2px; font-weight: 600; padding-top: 2px;">Thời gian giao</span>
                            <span><strong><%= CurrentOrder.NgayGiaoHang.ToString("dd/MM/yyyy") %></strong> - <%= CurrentOrder.GioGiaoHang %></span>
                        </div>
                        <div class="d-flex flex-column flex-sm-row gap-1 gap-sm-3">
                            <span class="text-uppercase text-muted" style="min-width: 145px; font-size: 11px; letter-spacing: 1.2px; font-weight: 600; padding-top: 2px;">Địa chỉ giao</span>
                            <span class="fw-semibold"><%= cleanAddress %></span>
                        </div>

                        <% if (!string.IsNullOrWhiteSpace(CurrentOrder.LoiNhanThiep)) { %>
                            <div class="gift-note-card">
                                <div>
                                    <span class="gift-note-label">Lời Nhắn Thiệp Viết Tay</span>
                                    <p class="gift-note-text">&ldquo;<%= CurrentOrder.LoiNhanThiep %>&rdquo;</p>
                                </div>
                                <div class="gift-note-wax" title="Huỳnh Trâm Flowers">HT</div>
                            </div>
                        <% } %>

                        <% if (!string.IsNullOrWhiteSpace(CurrentOrder.GhiChu)) { %>
                            <div class="florist-note-card">
                                <span class="gift-note-label" style="margin-bottom: 2px;">Ghi Chú Cho Florist</span>
                                <span><%= CurrentOrder.GhiChu %></span>
                            </div>
                        <% } %>
                    </div>

                    <div class="table-responsive pt-3" style="border-top: 1px solid #E6DCD0;">
                        <table class="table table-sm mb-0" style="font-size: 13.5px;">
                            <thead>
                                <tr class="text-muted" style="border-bottom: 1px solid #E2D7C9;">
                                    <th class="fw-semibold pb-2">Tác phẩm hoa</th>
                                    <th class="text-center fw-semibold pb-2">Số lượng</th>
                                    <th class="text-end fw-semibold pb-2">Đơn giá</th>
                                    <th class="text-end fw-semibold pb-2">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptItems" runat="server">
                                    <ItemTemplate>
                                        <tr style="border-bottom: 1px dashed #EAE0D5;">
                                            <td class="py-2.5 fw-semibold" style="color: #2A1B14;"><%# Eval("TenBoHoa") %></td>
                                            <td class="text-center py-2.5"><%# Eval("SoLuong") %></td>
                                            <td class="text-end py-2.5 text-muted"><%# string.Format("{0:#,##0} đ", Eval("DonGia")) %></td>
                                            <td class="text-end py-2.5 fw-bold" style="color: #2A1B14;"><%# string.Format("{0:#,##0} đ", Eval("ThanhTien")) %></td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                                <tr>
                                    <td colspan="3" class="text-end text-muted pt-3 border-0">Phí giao hoa:</td>
                                    <td class="text-end pt-3 border-0"><%= string.Format("{0:#,##0} đ", CurrentOrder.PhiGiaoHang) %></td>
                                </tr>
                                <% if (CurrentOrder.SoTienGiam > 0) { %>
                                    <tr>
                                        <td colspan="3" class="text-end text-success border-0">Giảm giá voucher:</td>
                                        <td class="text-end text-success border-0">-<%= string.Format("{0:#,##0} đ", CurrentOrder.SoTienGiam) %></td>
                                    </tr>
                                <% } %>
                                <tr>
                                    <td colspan="3" class="text-end fw-bold pt-2 border-0" style="font-size: 15px; color: #2A1B14;">Tổng thanh toán:</td>
                                    <td class="text-end fw-bold pt-2 border-0" style="font-size: 17px; color: #872F35;"><%= string.Format("{0:#,##0} đ", CurrentOrder.TongThanhToan) %></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="d-flex flex-wrap justify-content-center gap-3 mt-4">
                    <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-haute-outline text-decoration-none">
                        &larr; Về trang chủ
                    </a>
                    <a href="<%= ResolveUrl("~/Account/Orders.aspx") %>" class="btn btn-haute-primary text-decoration-none">
                        Xem lịch sử đơn hàng
                    </a>
                </div>
            </div>
        </div>
    </section>
</asp:Content>