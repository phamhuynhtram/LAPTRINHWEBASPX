using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Script.Serialization;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Wishlist : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();

        public string AllFlowersJson { get; set; }

        // tải danh sách sản phẩm yêu thích
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null && Session["User"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            var allFlowers = boHoaDAL.GetAll() ?? new List<BoHoa>();
            var dtoList = allFlowers.Select(b => new
            {
                MaBoHoa = b.MaBoHoa,
                TenBoHoa = b.TenBoHoa ?? "",
                GiaHienTai = b.GiaHienTai,
                Nhan = b.Nhan ?? "",
                ImageUrl = ResolveUrl(string.IsNullOrEmpty(b.HinhAnhChinh) ? "~/Images/no-image.png" : b.HinhAnhChinh),
                DetailUrl = ResolveUrl("~/FlowerDetail.aspx?id=" + b.MaBoHoa)
            }).ToList();

            var serializer = new JavaScriptSerializer();
            serializer.MaxJsonLength = Int32.MaxValue;
            AllFlowersJson = serializer.Serialize(dtoList);
        }
    }
}