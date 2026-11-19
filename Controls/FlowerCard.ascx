<%@ Control Language="C#" AutoEventWireup="true" CodeFile="FlowerCard.ascx.cs" Inherits="HuynhTramFlowers.Controls.FlowerCard" %>

<div class="flower-card">
    <div class="flower-card-thumb">
        <asp:PlaceHolder ID="phLeftBadge" runat="server">
            <span class="badge-tag-left"><asp:Literal ID="litLeftBadge" runat="server"></asp:Literal></span>
        </asp:PlaceHolder>
        <span class="badge-tag-right"><asp:Literal ID="litRightBadge" runat="server">GIAO HỎA TỐC</asp:Literal></span>
        
        <a href='<%= DetailUrl %>'>
            <img src='<%= ResolveUrl(HinhAnh) %>' alt='<%= TenBoHoa %>' loading="lazy" />
        </a>

        <button type="button" class="wishlist-heart-btn" data-id='<%= MaBoHoa %>' title="Thêm vào danh sách yêu thích">
            ♡
        </button>
    </div>

    <div class="flower-card-body">
        <div class="flower-card-header">
            <h3 class="flower-card-title">
                <a href='<%= DetailUrl %>'><%= TenBoHoa %></a>
            </h3>
            <div class="flower-card-price">
                <% if (CoGiamGia) { %>
                    <span class="flower-card-oldprice"><%= string.Format("{0:#,##0} đ", GiaGoc) %></span>
                <% } %>
                <%= string.Format("{0:#,##0} đ", GiaHienTai) %>
            </div>
        </div>

        <p class="flower-card-desc">
            <%= MoTaNgan %>
        </p>

        <% if (!string.IsNullOrEmpty(SoLoaiHoaText)) { %>
            <div class="flower-card-stems-count">
                🌸 <%= SoLoaiHoaText %>
            </div>
        <% } %>

        <div class="mt-auto">
            <button type="button" class="btn-reserve-order" onclick="onCardOrderClick(<%= MaBoHoa %>, '<%= DetailUrl %>')">
                + ĐẶT HOA NGAY
            </button>
        </div>
    </div>
</div>
