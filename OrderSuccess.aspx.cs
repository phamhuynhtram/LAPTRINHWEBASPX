using System;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class OrderSuccess : Page
    {
        private DonHangDAL donHangDAL = new DonHangDAL();
        public DonHang CurrentOrder { get; set; }
        public string VietQRImageUrl { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            string code = Request.QueryString["code"];
            if (string.IsNullOrEmpty(code))
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            CurrentOrder = donHangDAL.GetByCode(code);
            if (CurrentOrder == null)
            {
                Response.Redirect("~/Default.aspx");
                return;
            }

            if (!IsPostBack)
            {
                rptItems.DataSource = CurrentOrder.ChiTiet;
                rptItems.DataBind();

                // Tạo URL VietQR Napas
                string bank = "MB";
                string accNo = "0379226372";
                string accName = Server.UrlEncode("PHAM HUYNH TRAM");
                string memo = Server.UrlEncode(CurrentOrder.MaDonHangCode);
                int amount = (int)CurrentOrder.TongThanhToan;

                VietQRImageUrl = string.Format("https://img.vietqr.io/image/{0}-{1}-compact2.jpg?amount={2}&addInfo={3}&accountName={4}",
                    bank, accNo, amount, memo, accName);
            }
        }
    }
}
