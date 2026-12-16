<%@ Page Title="Quản Lý Bó Hoa" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="ManageBouquets.aspx.cs" Inherits="HuynhTramFlowers.Admin.ManageBouquets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .flower-item-row {
          display: flex;
          align-items: center;
          gap: 12px;
          padding: 8px 12px;
          border-bottom: 1px dashed #E5DCCF;
      }
      .img-preview-box {
          width: 90px;
          height: 90px;
          border-radius: 12px;
          border: 1px dashed #C9A961;
          background-color: #FFFBF7;
          display: flex;
          align-items: center;
          justify-content: center;
          overflow: hidden;
          flex-shrink: 0;
      }
      .img-preview-box img {
          width: 100%;
          height: 100%;
          object-fit: cover;
      }

      .haute-modal-backdrop {
          position: fixed;
          inset: 0;
          background: rgba(34, 21, 16, 0.35);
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
          max-width: 420px;
          background: linear-gradient(180deg, #FFFDF9 0%, #FAF5EE 100%);
          border: 1px solid #D8C092;
          border-radius: 22px;
          padding: 34px 30px 28px;
          text-align: center;
          box-shadow: 0 20px 50px rgba(34, 21, 16, 0.18);
          animation: hautePopUp 0.28s cubic-bezier(0.16, 1, 0.3, 1) forwards;
      }
      .haute-modal-close {
          position: absolute;
          top: 14px;
          right: 16px;
          width: 32px;
          height: 32px;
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
          transition: all 0.2s ease;
      }
      .haute-modal-close:hover {
          background: #872F35;
          border-color: #872F35;
          color: #FFFFFF;
      }
      .haute-modal-icon {
          width: 58px;
          height: 58px;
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
          font-size: 1.45rem;
          font-weight: 700;
          color: #2A1B14;
          margin-bottom: 10px;
      }
      .haute-modal-divider {
          width: 48px;
          height: 1px;
          background: #D1B073;
          margin: 0 auto 14px;
      }
      .haute-modal-msg {
          font-size: 14px;
          color: #5E4D48;
          line-height: 1.65;
          margin-bottom: 24px;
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
          transition: all 0.2s ease;
          box-shadow: 0 6px 16px rgba(135, 47, 53, 0.25);
      }
      .haute-modal-ok:hover {
          background-color: #6E2328;
          transform: translateY(-1px);
      }
      .admin-form-gradient-border {
          position: relative;
          background: linear-gradient(#FFFFFF, #FFFFFF) padding-box,
                      linear-gradient(135deg, #EADBC8 0%, #C5A059 50%, #EADBC8 100%) border-box;
          border: 1px solid transparent !important;
          border-radius: 16px;
          box-shadow: 0 12px 32px rgba(74, 50, 34, 0.05);
      }
      .admin-form-close-btn {
          position: absolute;
          top: 16px;
          right: 18px;
          width: 34px;
          height: 34px;
          border-radius: 50%;
          border: 1px solid #DFD2C2;
          background-color: #FAF6F0;
          color: #6B442A !important;
          font-size: 20px;
          font-weight: 500;
          line-height: 1;
          display: inline-flex;
          align-items: center;
          justify-content: center;
          text-decoration: none !important;
          cursor: pointer;
          transition: all 0.2s ease;
      }
      .admin-form-close-btn:hover {
          background-color: #6B442A;
          border-color: #6B442A;
          color: #FFFFFF !important;
      }
      .admin-filter-input,
      .admin-filter-select {
          height: 35px;
          padding-top: 0.25rem;
          padding-bottom: 0.25rem;
          border-color: #E5DCCF;
          border-radius: 9px;
          font-size: 13px;
          background-color: #FFFFFF;
          color: #2A1B14;
      }
      .admin-filter-input:focus,
      .admin-filter-select:focus {
          border-color: #C9A961;
          box-shadow: 0 0 0 0.2rem rgba(201, 169, 97, 0.18);
      }
      .btn-haute-add {
          height: 35px;
          padding: 0 18px;
          background: linear-gradient(135deg, #872F35 0%, #6E2328 100%);
          border: 1px solid #C9A961;
          border-radius: 9px;
          color: #FFFFFF !important;
          font-size: 12px;
          font-weight: 600;
          letter-spacing: 0.8px;
          text-transform: uppercase;
          white-space: nowrap;
          box-shadow: 0 4px 12px rgba(135, 47, 53, 0.22);
          transition: all 0.2s ease;
      }
      .btn-haute-add:hover {
          background: linear-gradient(135deg, #98363D 0%, #7A272D 100%);
          transform: translateY(-1px);
          box-shadow: 0 6px 16px rgba(135, 47, 53, 0.3);
      }
      .card:has(.bouquet-table),
      div[class*="card"]:has(.bouquet-table),
      div:has(> .table-responsive > .bouquet-table) {
          padding: 9px !important;
          overflow: hidden !important;
      }
      .card:has(.bouquet-table) .card-body {
          padding: 0 !important;
      }
      .table-responsive:has(.bouquet-table) {
          margin: 0 !important;
          padding: 0 !important;
          width: 100% !important;
      }
      .bouquet-table {
          width: 100%;
          margin-top: 0 !important;
          margin-bottom: 0 !important;
          font-size: 12.5px;
          border-collapse: separate;
          border-spacing: 0;
      }
      .bouquet-table thead th {
          font-size: 11.5px;
          font-weight: 600;
          padding: 11px 8px !important;
          white-space: nowrap;
          background-color: #FAF5EE !important;
          color: #5E4338;
          border-top: none !important;
          border-bottom: 1px solid #EAE0D5 !important;
      }
      .bouquet-table thead th:first-child {
          padding-left: 14px !important;
          border-top-left-radius: 12px;
          border-bottom-left-radius: 12px;
      }
      .bouquet-table thead th:last-child {
          padding-right: 14px !important;
          border-top-right-radius: 12px;
          border-bottom-right-radius: 12px;
      }
      .bouquet-table tbody td {
          padding: 9px 8px !important;
          line-height: 1.35;
          border-bottom: 1px solid #F0E8DC;
          transition: background-color 0.15s ease;
      }
      .bouquet-table tbody td:first-child {
          padding-left: 14px !important;
      }
      .bouquet-table tbody td:last-child {
          padding-right: 14px !important;
      }
      .bouquet-table tbody tr:hover > td {
          --bs-table-accent-bg: #FFF9F0;
          background-color: #FFF9F0 !important;
      }
      .bouquet-table tbody tr:hover > td:first-child {
          border-top-left-radius: 12px;
          border-bottom-left-radius: 12px;
      }
      .bouquet-table tbody tr:hover > td:last-child {
          border-top-right-radius: 12px;
          border-bottom-right-radius: 12px;
      }
      .bouquet-table tr.haute-last-visible td {
          border-bottom: none !important;
      }
      .bouquet-table .col-name {
          min-width: 150px;
          max-width: 220px;
          white-space: normal;
          word-break: break-word;
      }
      .bouquet-table .col-cat {
          min-width: 110px;
          max-width: 165px;
          white-space: normal;
          word-break: break-word;
      }
      .bouquet-table .act-btn {
          width: 30px !important;
          height: 30px !important;
          padding: 0 !important;
      }
      .bouquet-table .act-btn svg {
          width: 13px !important;
          height: 13px !important;
      }
      .act-btn {
          background-color: transparent !important;
      }
      .act-btn.act-edit {
          color: #8A6A2F !important;
          border-color: #DFCCA4 !important;
      }
      .act-btn.act-edit:hover {
          background-color: #C9A961 !important;
          border-color: #C9A961 !important;
          color: #FFFFFF !important;
          box-shadow: 0 6px 14px rgba(201, 169, 97, 0.30);
      }
      .act-btn.act-delete {
          color: #9E2A2B !important;
          border-color: #E3BFC1 !important;
      }
      .act-btn.act-delete:hover {
          background-color: #872F35 !important;
          border-color: #872F35 !important;
          color: #FFFFFF !important;
          box-shadow: 0 6px 14px rgba(135, 47, 53, 0.28);
      }
      .haute-pager-bar {
          display: flex;
          flex-wrap: wrap;
          justify-content: space-between;
          align-items: center;
          gap: 10px;
          padding: 12px 14px 4px;
          margin-top: 4px;
          border-top: 1px solid #F0E8DC;
      }
      .haute-pager-info {
          font-size: 12px;
          color: #7D6B62;
      }
      .haute-pager-btns {
          display: inline-flex;
          align-items: center;
          gap: 5px;
      }
      .haute-page-btn {
          min-width: 30px;
          height: 30px;
          padding: 0 8px;
          border-radius: 7px;
          border: 1px solid #E5DCCF;
          background-color: #FFFFFF;
          color: #5E4D48;
          font-size: 12px;
          font-weight: 600;
          display: inline-flex;
          align-items: center;
          justify-content: center;
          cursor: pointer;
          transition: all 0.2s ease;
      }
      .haute-page-btn:hover:not(:disabled) {
          border-color: #C9A961;
          color: #8A6824;
          background-color: #FAF6EE;
      }
      .haute-page-btn.active {
          background-color: #872F35;
          border-color: #872F35;
          color: #FFFFFF;
          box-shadow: 0 4px 10px rgba(135, 47, 53, 0.22);
      }
      .haute-page-btn:disabled {
          opacity: 0.4;
          cursor: not-allowed;
      }
      .haute-empty-state {
          display: none;
          padding: 58px 20px 44px;
          text-align: center;
      }
      .haute-empty-icon {
          color: #C9A961;
          margin-bottom: 12px;
          display: inline-flex;
          align-items: center;
          justify-content: center;
      }
      .haute-empty-title {
          font-size: 15px;
          font-weight: 700;
          color: #2A1B14;
          margin-bottom: 4px;
      }
      .haute-empty-desc {
          font-size: 13px;
          color: #8C7A70;
          margin-bottom: 0;
      }
      .haute-empty-divider {
          height: 1px;
          background-color: #EDE6DC;
          margin-top: 44px;
      }
      @keyframes hauteFadeIn {
          from { opacity: 0; }
          to { opacity: 1; }
      }
      @keyframes hautePopUp {
          from { opacity: 0; transform: translateY(14px) scale(0.96); }
          to { opacity: 1; transform: translateY(0) scale(1); }
      }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminContent" runat="server">
    <asp:UpdatePanel ID="upBouquets" runat="server" UpdateMode="Conditional">
        <Triggers>
            <asp:PostBackTrigger ControlID="btnSaveBouquet" />
        </Triggers>
        <ContentTemplate>
    <div class="d-flex flex-wrap flex-xl-nowrap justify-content-between align-items-center gap-2 mb-3 admin-page-header">
        <div class="d-flex flex-wrap flex-md-nowrap align-items-center gap-2">
            <div class="position-relative" style="width: 280px;">
                <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#8C7A70" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%); pointer-events: none;">
                    <circle cx="11" cy="11" r="8" /><line x1="21" y1="21" x2="16.65" y2="16.65" />
                </svg>
                <input type="text" id="txtSearchBouquet" class="form-control admin-filter-input ps-5" placeholder="Tìm tên bó hoa..." oninput="filterBouquetTable(true)" />
            </div>

            <select id="ddlFilterCategory" class="form-select admin-filter-select" style="width: auto; min-width: 285px;" onchange="filterBouquetTable(true)">
                <option value="">Tất cả danh mục</option>
            </select>

            <select id="ddlFilterBadge" class="form-select admin-filter-select" style="width: auto; min-width: 220px;" onchange="filterBouquetTable(true)">
                <option value="">Tất cả nhãn badge</option>
                <option value="Bestseller">Bestseller</option>
                <option value="Next Day Available">Next Day Available</option>
                <option value="Flash Sale">Flash Sale</option>
                <option value="Mới">Mới</option>
                <option value="__NONE__">Không gắn nhãn</option>
            </select>
        </div>

        <asp:Button ID="btnShowAddModal" runat="server" Text="+ THÊM BÓ HOA MỚI" CssClass="btn btn-haute-add flex-shrink-0" OnClick="btnShowAddModal_Click" />
    </div>

    <asp:Panel ID="pnlNotifyModal" runat="server" Visible="false">
        <div id="hauteNotifyBackdrop" class="haute-modal-backdrop" onclick="if(event.target === this) closeHauteNotifyModal();">
            <div class="haute-modal-card">
                <button type="button" class="haute-modal-close" aria-label="Đóng" onclick="closeHauteNotifyModal()">&times;</button>

                <asp:Panel ID="pnlIconSuccess" runat="server" CssClass="haute-modal-icon success">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12" />
                    </svg>
                </asp:Panel>

                <asp:Panel ID="pnlIconError" runat="server" Visible="false" CssClass="haute-modal-icon error">
                    <svg xmlns="http://www.w3.org/2000/svg" width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10" /><line x1="12" y1="8" x2="12" y2="12" /><line x1="12" y1="16" x2="12.01" y2="16" />
                    </svg>
                </asp:Panel>

                <div class="haute-modal-eyebrow">HAUTE ATELIER</div>
                <div class="haute-modal-title">
                    <asp:Literal ID="litModalTitle" runat="server">Hoàn Tất Thao Tác</asp:Literal>
                </div>
                <div class="haute-modal-divider"></div>
                <div class="haute-modal-msg">
                    <asp:Literal ID="litAlertMsg" runat="server"></asp:Literal>
                </div>

                <button type="button" class="haute-modal-ok" onclick="closeHauteNotifyModal()">OK</button>
            </div>
        </div>
    </asp:Panel>

    <div class="admin-card">
        <div id="bouquetTableWrapper" class="table-responsive">
            <asp:GridView ID="gvBouquets" runat="server" AutoGenerateColumns="false" CssClass="table table-hover align-middle bouquet-table" GridLines="None" OnRowCommand="gvBouquets_RowCommand">
                <Columns>
                    <asp:BoundField DataField="MaBoHoa" HeaderText="ID" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold text-nowrap" />
                    <asp:TemplateField HeaderText="Ảnh" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt="Hoa" style="width: 40px; height: 40px; object-fit: cover; border-radius: 7px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TenBoHoa" HeaderText="Tên bó hoa" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="fw-bold col-name" />
                    <asp:BoundField DataField="TenDanhMuc" HeaderText="Danh mục" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="col-cat" />
                    <asp:TemplateField HeaderText="Giá gốc" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# string.Format("{0:#,##0} đ", Eval("GiaGoc")) %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Giá KM" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap">
                        <ItemTemplate>
                            <%# Eval("GiaKhuyenMai") != null ? string.Format("{0:#,##0} đ", Eval("GiaKhuyenMai")) : "-" %>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Nhan" HeaderText="Nhãn" HeaderStyle-CssClass="text-muted" ItemStyle-CssClass="text-nowrap" />
                    <asp:BoundField DataField="SoLuotBan" HeaderText="Đã bán" HeaderStyle-CssClass="text-muted text-center" ItemStyle-CssClass="text-center text-nowrap" />
                    
                    <asp:TemplateField HeaderText="Thao tác" HeaderStyle-CssClass="text-muted text-end" ItemStyle-CssClass="text-end text-nowrap">
                        <ItemTemplate>
                            <div class="d-inline-flex gap-1 align-items-center">
                                <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="act-btn act-edit" ToolTip="Sửa bó hoa">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><path d="M17 3a2.828 2.828 0 1 1 4 4L7.5 20.5 2 22l1.5-5.5L17 3z" /></svg>
                                </asp:LinkButton>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteItem" CommandArgument='<%# Eval("MaBoHoa") %>' CssClass="act-btn act-delete" ToolTip="Xóa bó hoa" data-confirm-title="Xác Nhận Xóa" data-confirm-msg="Bạn có chắc chắn muốn xóa mềm bó hoa này không?" data-confirm-icon="warning" OnClientClick="return hauteConfirmAction(this);">
                                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6" /><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2" /><line x1="10" y1="11" x2="10" y2="17" /><line x1="14" y1="11" x2="14" y2="17" /></svg>
                                </asp:LinkButton>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>

        <div id="bouquetEmptyState" class="haute-empty-state">
           <div class="haute-empty-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="2.3" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(0 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(72 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(144 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(216 12 12)" />
                    <ellipse cx="12" cy="6.2" rx="2.3" ry="3.5" transform="rotate(288 12 12)" />
                </svg>
            </div>
            <div class="haute-empty-title">Không tìm thấy bó hoa nào phù hợp</div>
            <p class="haute-empty-desc">Hiện tại chưa có bó hoa nào khớp với từ khóa hoặc bộ lọc đã chọn.</p>
            <div class="haute-empty-divider"></div>
        </div>

        <div id="bouquetPagerBar" class="haute-pager-bar">
            <div id="bouquetPagerInfo" class="haute-pager-info"></div>
            <div id="bouquetPagerBtns" class="haute-pager-btns"></div>
        </div>
    </div>

    <asp:Panel ID="pnlEditForm" runat="server" Visible="false" CssClass="admin-card mt-4 admin-form-gradient-border">
        <asp:LinkButton ID="btnCloseEditTop" runat="server" CssClass="admin-form-close-btn" ToolTip="Đóng" OnClick="btnCancelEdit_Click">&times;</asp:LinkButton>
        <h5 class="fw-bold mb-3 pe-5" style="color: #7A3B3B;">
            <asp:Literal ID="litFormTitle" runat="server">Thêm Mới Bó Hoa</asp:Literal>
        </h5>
        <asp:HiddenField ID="hfEditId" runat="server" Value="0" />
        <asp:HiddenField ID="hfCurrentImage" runat="server" Value="" />

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Tên bó hoa *</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Ví dụ: Rose Bouquet"></asp:TextBox>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Danh mục *</label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="col-12 col-md-3">
                <label class="form-label fw-bold" style="font-size: 13px;">Nhãn Badge</label>
                <asp:DropDownList ID="ddlBadge" runat="server" CssClass="form-select">
                    <asp:ListItem Text="-- Không gắn nhãn --" Value=""></asp:ListItem>
                    <asp:ListItem Text="Bestseller" Value="Bestseller"></asp:ListItem>
                    <asp:ListItem Text="Next Day Available" Value="Next Day Available"></asp:ListItem>
                    <asp:ListItem Text="Flash Sale" Value="Flash Sale"></asp:ListItem>
                    <asp:ListItem Text="Mới" Value="Mới"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá gốc (VNĐ) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="550000"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Giá khuyến mãi (VNĐ)</label>
                <asp:TextBox ID="txtDiscountPrice" runat="server" CssClass="form-control" TextMode="Number" placeholder="Để trống nếu không giảm"></asp:TextBox>
            </div>
            <div class="col-12 col-md-4">
                <label class="form-label fw-bold" style="font-size: 13px;">Kích thước</label>
                <asp:TextBox ID="txtDimensions" runat="server" CssClass="form-control" placeholder="Cao 50cm, Rộng 40cm"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hình ảnh bó hoa (Chọn từ máy tính) *</label>
                <div class="d-flex flex-column flex-sm-row align-items-start align-items-sm-center gap-3 p-3 rounded-3" style="background-color: #FAF6F0; border: 1px solid #E5DCCF;">
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview" runat="server" ImageUrl="~/Content/images/rose.jpg" />
                    </div>
                    <div class="flex-grow-1 w-100">
                        <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control mb-1" accept=".jpg,.jpeg,.png,.webp,.gif" onchange="previewSelectedImage(this)" />
                        <small class="text-muted d-block">Hỗ trợ định dạng JPG, PNG, WEBP. Nếu đang sửa bó hoa, bỏ trống ô này nếu muốn giữ nguyên ảnh hiện tại.</small>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Dịp tặng phù hợp</label>
                <asp:TextBox ID="txtOccasions" runat="server" CssClass="form-control" placeholder="Sinh nhật, Kỷ niệm, Khai trương..."></asp:TextBox>
            </div>
            <div class="col-12 col-md-6">
                <label class="form-label fw-bold" style="font-size: 13px;">Mô tả ngắn</label>
                <asp:TextBox ID="txtShortDesc" runat="server" CssClass="form-control" placeholder="Giới thiệu ngắn gọn hiển thị dưới tên bó hoa"></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Ý nghĩa bó hoa</label>
                <asp:TextBox ID="txtPoeticMeaning" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Thông điệp và ý nghĩa gửi gắm qua bó hoa..."></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Chi tiết tác phẩm</label>
                <asp:TextBox ID="txtFullDesc" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Mô tả chi tiết phong cách cắm, chất liệu giấy gói, nơ..."></asp:TextBox>
            </div>

            <div class="col-12">
                <label class="form-label fw-bold" style="font-size: 13px;">Hướng dẫn bảo quản riêng</label>
                <asp:TextBox ID="txtCareGuide" runat="server" TextMode="MultiLine" Rows="2" CssClass="form-control" placeholder="Ví dụ: Cắt chéo cuống 45 độ, thay nước sạch mỗi ngày và để nơi thoáng mát."></asp:TextBox>
            </div>

            <div class="col-12">
                <div class="p-3 rounded-3" style="background-color: #FFFFF8; border: 1px solid #F0EBCE;">
                    <div class="fw-bold mb-2" style="color: #7A3B3B; font-size: 14px;">
                        Định Lượng Các Loài Hoa Cấu Thành Bó
                    </div>
                    <small class="text-muted d-block mb-3">Tích chọn loài hoa và điền số cành có trong bó hoa:</small>

                    <div class="row g-2">
                        <asp:Repeater ID="rptFlowerOptions" runat="server">
                            <ItemTemplate>
                                <div class="col-12 col-md-4">
                                    <div class="flower-item-row bg-white rounded border">
                                        <input type="checkbox" name="chkFlower" value='<%# Eval("MaLoaiHoa") %>' class="form-check-input" <%# Convert.ToBoolean(Eval("IsSelected")) ? "checked=\"checked\"" : "" %> />
                                        <div class="flex-grow-1" style="font-size: 13px; min-width: 0;">
                                            <strong><%# Eval("TenLoaiHoa") %></strong>
                                        </div>
                                        <div style="width: 70px;">
                                            <input type="number" name='txtStem_<%# Eval("MaLoaiHoa") %>' class="form-control form-control-sm text-center" value='<%# Eval("SoLuongCanh") %>' min="1" max="100" />
                                        </div>
                                        <small class="text-muted">cành</small>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>
        </div>

        <div class="text-end mt-4 admin-form-actions">
            <asp:Button ID="btnCancelEdit" runat="server" Text="Hủy bỏ" CssClass="btn btn-outline-secondary px-3 me-2" style="border-radius: 10px;" OnClick="btnCancelEdit_Click" />
            <asp:Button ID="btnSaveBouquet" runat="server" Text="LƯU BÓ HOA" CssClass="btn btn-dark px-4" style="background-color: #872F35; border: none; border-radius: 10px; font-weight: 600;" OnClick="btnSaveBouquet_Click" />
        </div>
    </asp:Panel>
        </ContentTemplate>
    </asp:UpdatePanel>

   <script>
// @ts-nocheck
var bouquetPageSize = 10;
var bouquetCurrentPage = 1;

function previewSelectedImage(input) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        reader.onload = function (e) {
            var img = document.getElementById('<%= imgPreview.ClientID %>');
                    if (img) {
                        img.src = e.target.result;
                    }
                };
                reader.readAsDataURL(input.files[0]);
            }
        }

        function closeHauteNotifyModal() {
            var modal = document.getElementById('hauteNotifyBackdrop');
            if (modal) {
                modal.style.display = 'none';
            }
        }

        function normalizeText(str) {
            return (str || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/g, 'd').trim();
        }

        function populateCategoryFilter() {
            var grid = document.getElementById('<%= gvBouquets.ClientID %>');
            var ddlCat = document.getElementById('ddlFilterCategory');
            if (!grid || !ddlCat) return;

            var currentVal = ddlCat.value;
            var categories = new Set();
            var rows = grid.querySelectorAll('tr');

            for (var i = 1; i < rows.length; i++) {
                var cells = rows[i].cells;
                if (cells && cells.length >= 4) {
                    var catText = cells[3].innerText.trim();
                    if (catText && catText !== '\u00a0') {
                        categories.add(catText);
                    }
                }
            }

            ddlCat.innerHTML = '<option value="">Tất cả danh mục</option>';
            categories.forEach(function (cat) {
                var opt = document.createElement('option');
                opt.value = cat;
                opt.textContent = cat;
                ddlCat.appendChild(opt);
            });

            if (currentVal && categories.has(currentVal)) {
                ddlCat.value = currentVal;
            }
        }

        function goToBouquetPage(page) {
            bouquetCurrentPage = page;
            filterBouquetTable(false);
        }

        function renderBouquetPagination(totalItems, totalPages) {
            var pagerBar = document.getElementById('bouquetPagerBar');
            var infoEl = document.getElementById('bouquetPagerInfo');
            var btnsEl = document.getElementById('bouquetPagerBtns');
            var emptyEl = document.getElementById('bouquetEmptyState');
            var tableWrap = document.getElementById('bouquetTableWrapper');
            if (!pagerBar || !infoEl || !btnsEl) return;

            if (totalItems === 0) {
                pagerBar.style.display = 'none';
                if (tableWrap) tableWrap.style.display = 'none';
                if (emptyEl) emptyEl.style.display = 'block';
                return;
            }

            if (emptyEl) emptyEl.style.display = 'none';
            if (tableWrap) tableWrap.style.display = 'block';
            pagerBar.style.display = 'flex';
            var startIdx = (bouquetCurrentPage - 1) * bouquetPageSize + 1;
            var endIdx = Math.min(bouquetCurrentPage * bouquetPageSize, totalItems);
            infoEl.textContent = 'Hiển thị ' + startIdx + '–' + endIdx + ' trên tổng ' + totalItems + ' bó hoa';

            btnsEl.innerHTML = '';

            var prevBtn = document.createElement('button');
            prevBtn.type = 'button';
            prevBtn.className = 'haute-page-btn';
            prevBtn.innerHTML = '&lsaquo;';
            prevBtn.disabled = bouquetCurrentPage <= 1;
            prevBtn.onclick = function () { goToBouquetPage(bouquetCurrentPage - 1); };
            btnsEl.appendChild(prevBtn);

            for (var p = 1; p <= totalPages; p++) {
                var pageBtn = document.createElement('button');
                pageBtn.type = 'button';
                pageBtn.className = 'haute-page-btn' + (p === bouquetCurrentPage ? ' active' : '');
                pageBtn.textContent = String(p);
                pageBtn.setAttribute('data-page', String(p));
                pageBtn.onclick = function () {
                    goToBouquetPage(parseInt(this.getAttribute('data-page'), 10));
                };
                btnsEl.appendChild(pageBtn);
            }

            var nextBtn = document.createElement('button');
            nextBtn.type = 'button';
            nextBtn.className = 'haute-page-btn';
            nextBtn.innerHTML = '&rsaquo;';
            nextBtn.disabled = bouquetCurrentPage >= totalPages;
            nextBtn.onclick = function () { goToBouquetPage(bouquetCurrentPage + 1); };
            btnsEl.appendChild(nextBtn);
        }

        function filterBouquetTable(resetPage) {
            if (resetPage) bouquetCurrentPage = 1;

            var grid = document.getElementById('<%= gvBouquets.ClientID %>');
            if (!grid) return;

            var searchInput = document.getElementById('txtSearchBouquet');
            var catSelect = document.getElementById('ddlFilterCategory');
            var badgeSelect = document.getElementById('ddlFilterBadge');

            var keyword = normalizeText(searchInput ? searchInput.value : '');
            var selectedCat = catSelect ? catSelect.value : '';
            var selectedBadge = badgeSelect ? badgeSelect.value : '';

            var rows = grid.querySelectorAll('tr');
            var matchedRows = [];

            for (var i = 1; i < rows.length; i++) {
                var row = rows[i];
                row.classList.remove('haute-last-visible');
                var cells = row.cells;
                if (!cells || cells.length < 7) continue;

                var nameText = normalizeText(cells[2].innerText);
                var catText = cells[3].innerText.trim();
                var badgeText = cells[6].innerText.replace(/\u00a0/g, '').trim();

                var matchKeyword = !keyword || nameText.indexOf(keyword) !== -1;
                var matchCat = !selectedCat || catText === selectedCat;
                var matchBadge = true;

                if (selectedBadge === '__NONE__') {
                    matchBadge = badgeText === '';
                } else if (selectedBadge) {
                    matchBadge = badgeText === selectedBadge;
                }

                if (matchKeyword && matchCat && matchBadge) {
                    matchedRows.push(row);
                } else {
                    row.style.display = 'none';
                }
            }

            var totalItems = matchedRows.length;
            var totalPages = Math.max(1, Math.ceil(totalItems / bouquetPageSize));
            if (bouquetCurrentPage > totalPages) bouquetCurrentPage = totalPages;

            var start = (bouquetCurrentPage - 1) * bouquetPageSize;
            var end = Math.min(start + bouquetPageSize, totalItems);

            for (var j = 0; j < matchedRows.length; j++) {
                if (j >= start && j < end) {
                    matchedRows[j].style.display = '';
                    if (j === end - 1) {
                        matchedRows[j].classList.add('haute-last-visible');
                    }
                } else {
                    matchedRows[j].style.display = 'none';
                }
            }

            renderBouquetPagination(totalItems, totalPages);
        }

        function initBouquetFilter() {
            populateCategoryFilter();
            filterBouquetTable(false);
        }

        document.addEventListener('DOMContentLoaded', initBouquetFilter);
        if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
            Sys.WebForms.PageRequestManager.getInstance().add_endRequest(initBouquetFilter);
        }

        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') {
                closeHauteNotifyModal();
            }
        });
   </script>
</asp:Content>