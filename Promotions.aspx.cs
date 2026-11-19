using System;
using System.Collections.Generic;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Promotions : Page
    {
        private MaGiamGiaDAL maGiamGiaDAL = new MaGiamGiaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadVouchers();
            }
        }

        private void LoadVouchers()
        {
            try
            {
                List<MaGiamGia> list = maGiamGiaDAL.GetAll();
                List<MaGiamGia> activeList = new List<MaGiamGia>();
                foreach (MaGiamGia v in list)
                {
                    if (v.TrangThai && v.SoLuongConLai > 0)
                    {
                        activeList.Add(v);
                    }
                }
                rptVouchers.DataSource = activeList;
                rptVouchers.DataBind();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Loi load voucher: " + ex.Message);
            }
        }
    }
}
