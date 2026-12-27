<%@ Page Title="Góc Trò Chuyện & Nhật Ký Hoa | HAUTE Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="GardenTalk.aspx.cs" Inherits="HuynhTramFlowers.GardenTalk" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .haute-notice {
            max-width: 620px;
            margin: 0 auto 28px;
            padding: 13px 22px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 13.5px;
            font-weight: 500;
            line-height: 1.5;
            box-shadow: 0 8px 24px rgba(42, 27, 20, 0.04);
        }
        .haute-notice-error {
            background-color: #FFFDF9;
            border: 1px solid #DFB5B8;
            color: #872F35;
        }
        .haute-notice-error::before {
            content: '!';
            flex-shrink: 0;
            width: 22px;
            height: 22px;
            border-radius: 50%;
            background-color: #F9ECEE;
            border: 1px solid #DFB5B8;
            color: #872F35;
            font-family: 'Playfair Display', Georgia, serif;
            font-weight: 700;
            font-size: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .haute-notice-success {
            background-color: #FFFDF9;
            border: 1px solid #DFC9A1;
            color: #4A3831;
        }
        .haute-notice-success::before {
            content: '✓';
            flex-shrink: 0;
            width: 22px;
            height: 22px;
            border-radius: 50%;
            background-color: #FAF3E6;
            border: 1px solid #C9A961;
            color: #9C7228;
            font-weight: 700;
            font-size: 11px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }
        .haute-liked-btn {
            background-color: #FAF1F1 !important;
            color: #872F35 !important;
            border: 1px solid #DFB8BB !important;
            font-weight: 600;
            cursor: default !important;
            pointer-events: none;
            opacity: 0.94;
        }
    </style>
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background: linear-gradient(135deg, #FFFBF7 0%, #FAF0E6 100%); border-bottom: 1px solid #EFE8E1;">
        <div class="container text-center py-4">
            <span class="badge-botanical mb-3 d-inline-block">GARDEN OF MEMORIES</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 38px;">Góc Trò Chuyện &amp; Nhật Ký Hoa Cỏ</h1>
            <p class="mx-auto text-muted mb-4" style="max-width: 650px; font-size: 15px; line-height: 1.8;">
                Nơi những người yêu hoa cùng HAUTE sẻ chia từng khoảnh khắc nhận hoa, câu chuyện kỷ niệm ngọt ngào
                và cảm xúc đong đầy trong từng đóa hoa tươi trao gửi.
            </p>
            <button type="button" class="btn btn-dark px-4 py-2 rounded-pill shadow-sm" style="background-color: #872F35; border: none; font-size: 14px;" data-bs-toggle="modal" data-bs-target="#modalShareStory">
                Chia Sẻ Câu Chuyện Của Bạn
            </button>
        </div>
    </section>

    <section class="py-5">
        <div class="container">
            <asp:UpdatePanel ID="upStories" runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="haute-notice haute-notice-success">
                        <span><asp:Literal ID="litAlert" runat="server" /></span>
                    </asp:Panel>

                    <div class="row g-4">
                        <asp:Repeater ID="rptStories" runat="server" OnItemCommand="rptStories_ItemCommand">
                            <ItemTemplate>
                                <div class="col-12 col-md-6 col-lg-4">
                                    <div class="card h-100 border-0 shadow-sm rounded-4 overflow-hidden" style="background-color: #FFFFFF;">
                                        <%# !string.IsNullOrEmpty(Eval("HinhAnh").ToString()) ? 
                                            "<div class='story-card-img-wrap' style='height: 240px; overflow: hidden;'>" +
                                            "<img src='" + ResolveUrl(Eval("HinhAnh").ToString()) + "' class='w-100 h-100' style='object-fit: cover;' alt='" + Eval("TieuDe") + "' />" +
                                            "</div>" : "" %>
                                        
                                        <div class="card-body p-4 d-flex flex-column">
                                            <div class="d-flex justify-content-between align-items-center mb-2" style="font-size: 12px; color: #8F7F77;">
                                                <span><strong><%# Eval("TenNguoiDang") %></strong></span>
                                                <span><%# string.Format("{0:dd/MM/yyyy}", Eval("NgayTao")) %></span>
                                            </div>
                                            <h5 class="serif-title mb-3" style="color: #2A1B14; font-size: 18px; line-height: 1.4;">
                                                <%# Eval("TieuDe") %>
                                            </h5>
                                            <p class="text-muted flex-grow-1" style="font-size: 13.5px; line-height: 1.7; white-space: pre-line;">
                                                <%# Eval("NoiDung") %>
                                            </p>

                                            <div class="d-flex justify-content-between align-items-center mt-3 pt-3 border-top" style="border-color: #F5EAE1 !important;">
                                                <asp:LinkButton ID="btnLike" runat="server" CommandName="Like" CommandArgument='<%# Eval("MaBaiDang") %>' Enabled='<%# !Convert.ToBoolean(Eval("DaThich")) %>' CssClass='<%# Convert.ToBoolean(Eval("DaThich")) ? "btn btn-sm rounded-pill px-3 py-1 haute-liked-btn" : "btn btn-sm btn-outline-danger rounded-pill px-3 py-1" %>' style="font-size: 12px;">
                                                    <%# Convert.ToBoolean(Eval("DaThich")) ? "<svg xmlns='http://www.w3.org/2000/svg' width='15' height='15' viewBox='0 0 24 24' fill='#d96b78' style='vertical-align: -2px; margin-right: 4px;'><path d='M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z'></path></svg>Đã yêu thích (" + Eval("SoLuotThich") + ")" : "<svg xmlns='http://www.w3.org/2000/svg' width='15' height='15' viewBox='0 0 24 24' fill='none' stroke='#8c7a7a' stroke-width='2' stroke-linecap='round' stroke-linejoin='round' style='vertical-align: -2px; margin-right: 4px;'><path d='M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z'></path></svg>Yêu thích (" + Eval("SoLuotThich") + ")" %>
                                                </asp:LinkButton>
                                                <small class="text-muted" style="font-size: 11px;">#KỷNiệmHoaTươi</small>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
    </section>

    <div class="modal fade" id="modalShareStory" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content rounded-4 border-0 shadow">
                <div class="modal-header border-0 pb-0">
                    <h5 class="serif-title" style="color: #7A3B3B;">Gửi Gắm Kỷ Niệm Cùng Hoa Tươi</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label" style="font-size: 13px; font-weight: 600;">Họ và tên của bạn</label>
                        <asp:TextBox ID="txtAuthorName" runat="server" CssClass="form-control" placeholder="Ví dụ: Hoàng Lan (Cao Lãnh)" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size: 13px; font-weight: 600;">Tiêu đề câu chuyện</label>
                        <asp:TextBox ID="txtStoryTitle" runat="server" CssClass="form-control" placeholder="Ví dụ: Bất ngờ ngọt ngào ngày kỷ niệm 3 năm..." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size: 13px; font-weight: 600;">Lời tâm sự / Trải nghiệm</label>
                        <asp:TextBox ID="txtStoryContent" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" placeholder="Kể cho HAUTE và mọi người nghe về nụ cười của người nhận hay cảm xúc của bạn khi nhận được hoa nhé..." />
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size: 13px; font-weight: 600;">Ảnh hoa thực tế (tùy chọn)</label>
                        <asp:FileUpload ID="fuStoryImage" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.webp" />
                        <small class="text-muted d-block mt-1" style="font-size: 12px;">Nếu không tải ảnh lên, HAUTE sẽ tự chọn một hình ảnh hoa ngẫu nhiên.</small>
                    </div>
                </div>
                <div class="modal-footer border-0 pt-0">
                    <button type="button" class="btn btn-outline-secondary rounded-pill px-4" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnSubmitStory" runat="server" Text="Gửi câu chuyện" OnClick="btnSubmitStory_Click" CssClass="btn btn-dark rounded-pill px-4" style="background-color: #872F35; border: none;" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>