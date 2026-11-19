using System;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Account
{
    public partial class Wishlist : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Hiển thị danh sách các bó hoa nổi bật hoặc yêu thích
                var list = boHoaDAL.GetFeatured(4);
                rptWishlist.DataSource = list;
                rptWishlist.DataBind();
            }
        }
    }
}
