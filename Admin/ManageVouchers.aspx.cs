using System;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageVouchers : Page
    {
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvVouchers.DataSource = maGiamGiaDAL.GetAll();
                gvVouchers.DataBind();
            }
        }
    }
}
