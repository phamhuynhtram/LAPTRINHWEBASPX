using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public partial class Flowers : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();
        private DanhMucDAL danhMucDAL = new DanhMucDAL();

        public int SelectedCatId { get; set; }
        public int TotalAllFlowers { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["cat"] != null)
                {
                    int catId;
                    if (int.TryParse(Request.QueryString["cat"], out catId))
                    {
                        SelectedCatId = catId;
                    }
                }

                if (Request.QueryString["q"] != null)
                {
                    txtKeyword.Text = Request.QueryString["q"];
                }

                LoadCategories();
                LoadFlowers();
            }
        }

        // tải danh sách danh mục
        private void LoadCategories()
        {
            var categories = danhMucDAL.GetAll(true);
            rptCategories.DataSource = categories;
            rptCategories.DataBind();

            int total = 0;
            foreach (var c in categories)
            {
                total += c.SoLuongBoHoa;
            }
            TotalAllFlowers = total;
        }

        // tải và lọc danh sách bó hoa
        private void LoadFlowers()
        {
            int? cat = SelectedCatId > 0 ? (int?)SelectedCatId : null;
            int? flowerId = null;

            if (Request.QueryString["flowerId"] != null)
            {
                int parsedFlowerId;
                if (int.TryParse(Request.QueryString["flowerId"], out parsedFlowerId) && parsedFlowerId > 0)
                {
                    flowerId = parsedFlowerId;
                }
            }

            decimal? minPrice = null;
            decimal? maxPrice = null;

            switch (rblPriceRange.SelectedValue)
            {
                case "under_500":
                    maxPrice = 500000;
                    break;
                case "500_1000":
                    minPrice = 500000;
                    maxPrice = 1000000;
                    break;
                case "1000_2000":
                    minPrice = 1000000;
                    maxPrice = 2000000;
                    break;
                case "over_2000":
                    minPrice = 2000000;
                    break;
            }

            string keyword = txtKeyword.Text.Trim();
            string sortBy = ddlSort.SelectedValue;

            List<BoHoa> list = boHoaDAL.GetAll(cat, minPrice, maxPrice, keyword, sortBy, flowerId);

            if (string.IsNullOrEmpty(sortBy) || sortBy == "moi_nhat")
            {
                list = list.OrderBy(b => b.MaBoHoa).ToList();
            }

            litResultCount.Text = list.Count.ToString();

            if (list.Count == 0)
            {
                pnlNoResult.Visible = true;
                rptFlowers.Visible = false;
            }
            else
            {
                pnlNoResult.Visible = false;
                rptFlowers.Visible = true;
                rptFlowers.DataSource = list;
                rptFlowers.DataBind();
            }
        }

        // lọc bó hoa theo từ khóa
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadFlowers();
        }

        // lọc bó hoa theo khoảng giá
        protected void rblPriceRange_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadFlowers();
        }

        // sắp xếp danh sách bó hoa
        protected void ddlSort_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadFlowers();
        }
    }
}