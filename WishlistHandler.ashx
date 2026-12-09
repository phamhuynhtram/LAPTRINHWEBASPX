<%@ WebHandler Language="C#" Class="HuynhTramFlowers.WishlistHandler" %>

using System;
using System.Collections.Generic;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;
using HuynhTramFlowers.Data;

namespace HuynhTramFlowers
{
    public class WishlistHandler : IHttpHandler, IRequiresSessionState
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
                    requireLogin = true,
                    ids = new int[0]
                }));
                return;
            }

            string action = (context.Request["action"] ?? "list").Trim().ToLower();
            var dal = new YeuThichDAL();

            try
            {
                if (action == "toggle")
                {
                    int maBoHoa;
                    if (!int.TryParse(context.Request["maBoHoa"], out maBoHoa) || maBoHoa <= 0)
                    {
                        context.Response.Write(serializer.Serialize(new { success = false, message = "Mã bó hoa không hợp lệ." }));
                        return;
                    }

                    bool isAdded;
                    dal.Toggle(userId, maBoHoa, out isAdded);
                    var ids = dal.GetBouquetIdsByUser(userId);

                    context.Response.Write(serializer.Serialize(new
                    {
                        success = true,
                        added = isAdded,
                        ids = ids
                    }));
                    return;
                }

                if (action == "remove")
                {
                    int maBoHoa;
                    if (int.TryParse(context.Request["maBoHoa"], out maBoHoa) && maBoHoa > 0)
                    {
                        dal.Remove(userId, maBoHoa);
                    }
                    var ids = dal.GetBouquetIdsByUser(userId);
                    context.Response.Write(serializer.Serialize(new
                    {
                        success = true,
                        ids = ids
                    }));
                    return;
                }

                var currentIds = dal.GetBouquetIdsByUser(userId);
                context.Response.Write(serializer.Serialize(new
                {
                    success = true,
                    ids = currentIds
                }));
            }
            catch (Exception ex)
            {
                context.Response.Write(serializer.Serialize(new
                {
                    success = false,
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