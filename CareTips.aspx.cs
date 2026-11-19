using System;
using System.Collections.Generic;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class CareTips : Page
    {
        private BaiVietDAL dal = new BaiVietDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCareArticles();
            }
        }

        private void LoadCareArticles()
        {
            try
            {
                List<BaiViet> list = dal.GetAll();
                rptArticles.DataSource = list;
                rptArticles.DataBind();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Loi load care articles: " + ex.Message);
            }
        }
    }
}
