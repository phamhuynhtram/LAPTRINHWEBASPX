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
            pnlNotifyModal.Visible = false;
            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        private void ShowNotifyModal(string title, string message, bool isError = false)
        {
            pnlNotifyModal.Visible = true;
            litModalTitle.Text = title;
            litAlertMsg.Text = message;
            pnlIconSuccess.Visible = !isError;
            pnlIconError.Visible = isError;
        }

        // tải danh sách tin nhắn
        private void LoadMessages()
        {
            gvMessages.DataSource = tinNhanDAL.GetAll();
            gvMessages.DataBind();
        }

        protected void btnCancelReply_Click(object sender, EventArgs e)
        {
            pnlReplyForm.Visible = false;
        }

        // phản hồi hoặc xóa tin nhắn
        protected void gvMessages_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ReplyMsg")
            {
                var msg = tinNhanDAL.GetById(id);
                if (msg != null)
                {
                    pnlNotifyModal.Visible = false;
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
                    try
                    {
                        System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyMessagesUpdated").Invoke(null, null);
                    }
                    catch { }
                    ShowNotifyModal("Đã Xóa Tin Nhắn", "Đã xóa tin nhắn tư vấn #" + id + " thành công.");
                    pnlReplyForm.Visible = false;
                    LoadMessages();
                }
                catch
                {
                    ShowNotifyModal("Không Thể Xóa Tin Nhắn", "Đã xảy ra lỗi trong quá trình xóa tin nhắn này.", true);
                }
            }
        }

        // gửi phản hồi tin nhắn
        protected void btnSendReply_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfMessageId.Value);
            string replyText = txtShopReply.Text.Trim();

            if (string.IsNullOrEmpty(replyText))
            {
                ShowNotifyModal("Thiếu Nội Dung Phản Hồi", "Vui lòng nhập nội dung phản hồi cho khách hàng trước khi lưu.", true);
                return;
            }

            if (tinNhanDAL.Reply(id, replyText))
            {
                try
                {
                    System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyMessagesUpdated").Invoke(null, null);
                }
                catch { }
                ShowNotifyModal("Đã Gửi Phản Hồi", "Đã gửi phản hồi.");
                pnlReplyForm.Visible = false;
                LoadMessages();
            }
        }
    }
}