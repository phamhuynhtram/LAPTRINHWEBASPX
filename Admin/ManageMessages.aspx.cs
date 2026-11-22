using System;
using System.Web.UI;
using System.Web.UI.WebControls;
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
                LoadMessages();
            }
        }

        private void LoadMessages()
        {
            gvMessages.DataSource = tinNhanDAL.GetAll();
            gvMessages.DataBind();
        }

        protected void btnCancelReply_Click(object sender, EventArgs e)
        {
            pnlReplyForm.Visible = false;
        }

        protected void gvMessages_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ReplyMsg")
            {
                var msg = tinNhanDAL.GetById(id);
                if (msg != null)
                {
                    pnlAlert.Visible = false;
                    pnlReplyForm.Visible = true;
                    litReplyId.Text = msg.MaTinNhan.ToString();
                    hfMessageId.Value = msg.MaTinNhan.ToString();
                    txtCustomerInfo.Text = msg.HoTenKhach + " - SĐT: " + msg.SdtKhach;
                    txtSentTime.Text = msg.NgayGui.ToString("dd/MM/yyyy HH:mm");
                    txtCustomerContent.Text = msg.NoiDung;
                    txtShopReply.Text = msg.PhiaShopTraLoi;
                }
            }
            else if (e.CommandName == "DeleteMsg")
            {
                try
                {
                    tinNhanDAL.Delete(id);
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                    litAlertMsg.Text = "Đã xóa tin nhắn #" + id + " thành công!";
                    pnlReplyForm.Visible = false;
                    LoadMessages();
                }
                catch
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                    litAlertMsg.Text = "Không thể xóa tin nhắn này!";
                }
            }
        }

        protected void btnSendReply_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfMessageId.Value);
            string replyText = txtShopReply.Text.Trim();

            if (string.IsNullOrEmpty(replyText))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-danger py-2 mb-3";
                litAlertMsg.Text = "Vui lòng nhập nội dung phản hồi cho khách hàng!";
                return;
            }

            if (tinNhanDAL.Reply(id, replyText))
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert alert-success py-2 mb-3";
                litAlertMsg.Text = "Đã lưu phản hồi tư vấn cho tin nhắn #" + id + " thành công!";
                pnlReplyForm.Visible = false;
                LoadMessages();
            }
        }
    }
}