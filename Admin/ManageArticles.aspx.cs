using System;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageArticles : Page
    {
        private BaiVietDAL baiVietDAL = new BaiVietDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvArticles.DataSource = baiVietDAL.GetAll();
                gvArticles.DataBind();
            }
        }
    }
}
