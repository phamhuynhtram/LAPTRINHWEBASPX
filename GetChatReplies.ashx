<%@ WebHandler Language="C#" Class="HuynhTramFlowers.GetChatReplies" %>

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public class GetChatReplies : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";
            JavaScriptSerializer js = new JavaScriptSerializer();

            try
            {
                string sdt = (context.Request.QueryString["sdt"] ?? "").Trim();
                int? userId = null;

                if (context.Session != null && context.Session["UserId"] != null)
                {
                    int parsedId;
                    if (int.TryParse(context.Session["UserId"].ToString(), out parsedId))
                    {
                        userId = parsedId;
                    }
                }

                if (string.IsNullOrEmpty(sdt) && userId == null)
                {
                    context.Response.Write(js.Serialize(new { success = false, message = "Vui lòng nhập số điện thoại để xem phản hồi." }));
                    return;
                }

                TinNhanDAL dal = new TinNhanDAL();
                List<TinNhan> messages = dal.GetMessagesForCustomer(sdt, userId);

                var result = new List<object>();
                foreach (var m in messages)
                {
                    result.Add(new
                    {
                        id = m.MaTinNhan,
                        hoTen = m.HoTenKhach,
                        sdt = m.SdtKhach,
                        noiDung = m.NoiDung,
                        traLoi = m.PhiaShopTraLoi ?? "",
                        ngayGui = m.NgayGui.ToString("dd/MM/yyyy HH:mm")
                    });
                }

                context.Response.Write(js.Serialize(new { success = true, items = result }));
            }
            catch (Exception ex)
            {
                context.Response.Write(js.Serialize(new { success = false, message = ex.Message }));
            }
        }

        public bool IsReusable { get { return false; } }
    }
}