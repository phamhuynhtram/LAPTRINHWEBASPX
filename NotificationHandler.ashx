<%@ WebHandler Language="C#" Class="HuynhTramFlowers.NotificationHandler" %>

using System;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers
{
    public class NotificationHandler : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";
            var serializer = new JavaScriptSerializer();

            int userId = GetCurrentUserId(context);
            if (userId <= 0)
            {
                context.Response.Write(serializer.Serialize(new
                {
                    success = false,
                    isLoggedIn = false,
                    unreadCount = 0,
                    items = new object[0]
                }));
                return;
            }

            string action = (context.Request["action"] ?? "list").Trim().ToLower();
            var dal = new ThongBaoDAL();

            try
            {
                if (action == "read")
                {
                    int id;
                    if (int.TryParse(context.Request["id"], out id) && id > 0)
                    {
                        dal.MarkAsRead(userId, id);
                    }
                }
                else if (action == "readall")
                {
                    dal.MarkAllAsRead(userId);
                }
                else if (action == "clearall")
                {
                    dal.ClearAll(userId);
                }

                int unreadCount;
                var items = dal.GetByUser(userId, out unreadCount);

                context.Response.Write(serializer.Serialize(new
                {
                    success = true,
                    isLoggedIn = true,
                    unreadCount = unreadCount,
                    items = items
                }));
            }
            catch (Exception ex)
            {
                context.Response.Write(serializer.Serialize(new
                {
                    success = false,
                    isLoggedIn = true,
                    message = ex.Message
                }));
            }
        }

        private int GetCurrentUserId(HttpContext context)
        {
            if (context.Session == null) return 0;

            if (context.Session["UserId"] != null)
            {
                int id;
                if (int.TryParse(context.Session["UserId"].ToString(), out id) && id > 0)
                    return id;
            }

            if (context.Session["User"] != null)
            {
                object userObj = context.Session["User"];
                var prop = userObj.GetType().GetProperty("MaNguoiDung") ?? userObj.GetType().GetProperty("UserId") ?? userObj.GetType().GetProperty("Id");
                if (prop != null)
                {
                    object val = prop.GetValue(userObj, null);
                    int id;
                    if (val != null && int.TryParse(val.ToString(), out id) && id > 0)
                        return id;
                }
            }

            return 0;
        }

        public bool IsReusable
        {
            get { return false; }
        }
    }
}