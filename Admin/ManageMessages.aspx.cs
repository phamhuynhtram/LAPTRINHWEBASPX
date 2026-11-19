using System;
using System.Web.UI;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers.Admin
{
    public partial class ManageMessages : Page
    {
        private TinNhanDAL tinNhanDAL = new TinNhanDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvMessages.DataSource = tinNhanDAL.GetAll();
                gvMessages.DataBind();
            }
        }
    }
}
