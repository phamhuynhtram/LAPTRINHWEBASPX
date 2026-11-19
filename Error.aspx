<%@ Page Title="Trang Không Tồn Tại | HuynhTram Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Error.aspx.cs" Inherits="ErrorPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5 text-center my-5">
        <div class="container py-5">
            <div class="mb-4" style="font-size: 70px;">🥀</div>
            <span class="badge-botanical mb-3 d-inline-block">THÔNG BÁO TỪ KHU VƯỜN</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 36px;">Cánh Hoa Dường Như Đã Lạc Lối...</h1>
            <p class="mx-auto text-muted mb-4" style="max-width: 580px; font-size: 15px; line-height: 1.8;">
                Trang quý khách đang tìm kiếm hiện không tồn tại, đã được chuyển dời hoặc đang được nghệ nhân HuynhTram chăm chút lại.
                Xin đừng bận lòng, hãy quay về trang chủ để thưởng thức những đóa hoa ngát hương.
            </p>
            <div class="d-flex justify-content-center gap-3">
                <a href='<%= ResolveUrl("~/Default.aspx") %>' class="btn btn-dark rounded-pill px-4 py-2" style="background-color: #2A1B14; font-size: 14px;">
                    🌸 Về Trang Chủ
                </a>
                <a href='<%= ResolveUrl("~/Flowers.aspx") %>' class="btn btn-outline-secondary rounded-pill px-4 py-2" style="font-size: 14px; border-color: #D1B073; color: #7A3B3B;">
                    Bộ Sưu Tập Hoa
                </a>
            </div>
        </div>
    </section>
</asp:Content>
