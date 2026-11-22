using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers.Account
{
    public partial class Wishlist : Page
    {
        private BoHoaDAL boHoaDAL = new BoHoaDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Account/Login.aspx?returnUrl=" + Server.UrlEncode(Request.RawUrl));
                return;
            }

            if (!IsPostBack)
            {
                BindWishlist(new List<int>());
            }
        }

        protected void btnSyncWishlist_Click(object sender, EventArgs e)
        {
            var ids = ParseIds(hfWishlistIds.Value);
            BindWishlist(ids);
        }

        protected void rptWishlist_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Remove")
            {
                int removeId = Convert.ToInt32(e.CommandArgument);
                var ids = ParseIds(hfWishlistIds.Value);
                ids.RemoveAll(x => x == removeId);
                hfWishlistIds.Value = string.Join(",", ids);

                BindWishlist(ids);
            }
        }

        private List<int> ParseIds(string raw)
        {
            var result = new List<int>();
            if (string.IsNullOrWhiteSpace(raw)) return result;

            foreach (var part in raw.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries))
            {
                int id;
                if (int.TryParse(part.Trim(), out id) && !result.Contains(id))
                {
                    result.Add(id);
                }
            }
            return result;
        }

        private void BindWishlist(List<int> likedIds)
        {
            if (likedIds == null || likedIds.Count == 0)
            {
                rptWishlist.DataSource = null;
                rptWishlist.DataBind();
                pnlEmptyWishlist.Visible = true;
                return;
            }

            var allFlowers = boHoaDAL.GetAll() ?? new List<BoHoa>();
            var matched = allFlowers.Where(b => likedIds.Contains(b.MaBoHoa)).ToList();

            rptWishlist.DataSource = matched;
            rptWishlist.DataBind();

            pnlEmptyWishlist.Visible = (matched.Count == 0);
        }
    }
}