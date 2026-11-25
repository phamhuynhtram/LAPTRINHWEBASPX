using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Default : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeaturedFlowers();
            }
        }

        private void LoadFeaturedFlowers()
        {
            List<BoHoa> flowers = boHoaDAL.GetFeatured(8)
                                          .OrderBy(f => f.MaBoHoa)
                                          .ToList();
            rptFeaturedFlowers.DataSource = flowers;
            rptFeaturedFlowers.DataBind();
        }

        public string GetCategoryGroup(string tenDanhMuc)
        {
            if (string.IsNullOrEmpty(tenDanhMuc)) return "all";
            string lower = tenDanhMuc.ToLower();
            if (lower.Contains("tình yêu") || lower.Contains("sinh nhật") || lower.Contains("cưới"))
                return "pastel";
            if (lower.Contains("khai trương") || lower.Contains("tốt nghiệp"))
                return "gold";
            if (lower.Contains("tri ân") || lower.Contains("valentine"))
                return "red";
            if (lower.Contains("độc bản") || lower.Contains("để bàn") || lower.Contains("bespoke"))
                return "bespoke";
            return "all";
        }
    }
}