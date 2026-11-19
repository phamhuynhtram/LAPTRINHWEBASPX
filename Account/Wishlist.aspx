<%@ Page Title="Hoa Yêu Thích" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Wishlist.aspx.cs" Inherits="HuynhTramFlowers.Account.Wishlist" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5" style="background-color: #FFFBF7;">
        <div class="container">
            <h2 class="serif-title mb-1" style="color: #2A1B14;">Danh Sách Bó Hoa Yêu Thích</h2>
            <p class="text-muted mb-4" style="font-size: 13.5px;">Những đóa hoa bạn đã lưu lại để trao tặng trong những dịp đặc biệt</p>

            <div class="row g-4" id="wishlistContainer">
                <asp:Repeater ID="rptWishlist" runat="server">
                    <ItemTemplate>
                        <div class="col-12 col-sm-6 col-md-3">
                            <div class="flower-card">
                                <div class="flower-card-thumb">
                                    <span class="badge-tag-left"><%# Eval("Nhan") %></span>
                                    <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'>
                                        <img src='<%# ResolveUrl(Eval("HinhAnhChinh").ToString()) %>' alt='<%# Eval("TenBoHoa") %>' loading="lazy" />
                                    </a>
                                </div>
                                <div class="flower-card-body">
                                    <h3 class="flower-card-title">
                                        <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>'><%# Eval("TenBoHoa") %></a>
                                    </h3>
                                    <div class="flower-card-price">
                                        <%# string.Format("{0:#,##0} đ", Eval("GiaHienTai")) %>
                                    </div>
                                    <div class="mt-auto pt-3">
                                        <a href='<%# ResolveUrl("~/FlowerDetail.aspx?id=" + Eval("MaBoHoa")) %>' class="btn btn-sm btn-dark w-100 py-2" style="background-color: #872F35; border: none; border-radius: 10px;">
                                            Xem chi tiết & Đặt hoa
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>
</asp:Content>
