<%@ Page Title="Trang Không Tồn Tại | HuynhTram Flowers" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Error.aspx.cs" Inherits="ErrorPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="py-5 text-center my-5">
        <div class="container py-5">
            <div class="mb-4 d-flex justify-content-center">
                <div class="d-inline-flex align-items-center justify-content-center rounded-circle"
                     style="width: 88px; height: 88px; background-color: #F7F2EA; border: 1px solid #E4D5B7; box-shadow: 0 8px 24px rgba(122, 59, 59, 0.06);">
                    <svg width="46" height="46" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">
                        <g stroke="#7A3B3B" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M32 27C23.5 22 23.5 9 32 9C40.5 9 40.5 22 32 27Z" fill="#EFE4D6" fill-opacity="0.55" />
                            <path d="M32 27C23.5 22 23.5 9 32 9C40.5 9 40.5 22 32 27Z" fill="#EFE4D6" fill-opacity="0.55" transform="rotate(72 32 32)" />
                            <path d="M32 27C23.5 22 23.5 9 32 9C40.5 9 40.5 22 32 27Z" fill="#EFE4D6" fill-opacity="0.55" transform="rotate(144 32 32)" />
                            <path d="M32 27C23.5 22 23.5 9 32 9C40.5 9 40.5 22 32 27Z" fill="#EFE4D6" fill-opacity="0.55" transform="rotate(216 32 32)" />
                            <path d="M32 27C23.5 22 23.5 9 32 9C40.5 9 40.5 22 32 27Z" fill="#EFE4D6" fill-opacity="0.55" transform="rotate(288 32 32)" />
                        </g>
                        <circle cx="32" cy="32" r="5.5" fill="#FAF8F5" stroke="#C5A059" stroke-width="1.5" />
                        <circle cx="32" cy="32" r="2" fill="#7A3B3B" />
                    </svg>
                </div>
            </div>
            <span class="badge-botanical mb-3 d-inline-block">THÔNG BÁO TỪ KHU VƯỜN</span>
            <h1 class="serif-title mb-3" style="color: #7A3B3B; font-size: 36px;">Cánh Hoa Dường Như Đã Lạc Lối...</h1>
            <p class="mx-auto text-muted mb-4" style="max-width: 580px; font-size: 15px; line-height: 1.8;">
                Trang quý khách đang tìm kiếm hiện không tồn tại, đã được chuyển dời hoặc đang được nghệ nhân HuynhTram chăm chút lại.
                Xin đừng bận lòng, hãy quay về trang chủ để thưởng thức những đóa hoa ngát hương.
            </p>
            <div class="d-flex justify-content-center gap-3">
                <a href='<%= ResolveUrl("~/Default.aspx") %>' class="btn btn-dark rounded-pill px-4 py-2" style="background-color: #2A1B14; font-size: 14px;">
                    Về Trang Chủ
                </a>
                <a href='<%= ResolveUrl("~/Flowers.aspx") %>' class="btn btn-outline-secondary rounded-pill px-4 py-2" style="font-size: 14px; border-color: #D1B073; color: #7A3B3B;">
                    Bộ Sưu Tập Hoa
                </a>
            </div>
        </div>
    </section>
</asp:Content>