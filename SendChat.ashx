<%@ WebHandler Language="C#" Class="HuynhTramFlowers.SendChat" %>

using System;
using System.Web;
using System.Web.SessionState;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public class SendChat : IHttpHandler, IRequiresSessionState
    {
        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";

            try
            {
                string hoTen = (context.Request.Form["hoTen"] ?? "").Trim();
                string sdt = (context.Request.Form["sdt"] ?? "").Trim();
                string noiDung = (context.Request.Form["noiDung"] ?? "").Trim();

                if (string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(sdt) || string.IsNullOrEmpty(noiDung))
                {
                    context.Response.Write("{\"success\":false,\"message\":\"Vui lòng điền đủ họ tên, SĐT và nội dung!\"}");
                    return;
                }

                int? userId = null;
                if (context.Session != null && context.Session["UserId"] != null)
                {
                    int parsedId;
                    if (int.TryParse(context.Session["UserId"].ToString(), out parsedId))
                    {
                        userId = parsedId;
                    }
                }

                TinNhan msg = new TinNhan
                {
                    MaNguoiDung = userId,
                    HoTenKhach = hoTen,
                    SdtKhach = sdt,
                    NoiDung = noiDung
                };

                TinNhanDAL dal = new TinNhanDAL();
                int newId = dal.SendMessage(msg);

                if (newId > 0)
                {
                    try
                    {
                        System.Web.Compilation.BuildManager.GetCompiledType("~/RealtimeSync.ashx").GetMethod("NotifyAdminSupportMessage").Invoke(null, null);
                    }
                    catch { }
                    context.Response.Write("{\"success\":true}");
                }
                else
                {
                    context.Response.Write("{\"success\":false,\"message\":\"Không thể lưu tin nhắn lúc này.\"}");
                }
            }
            catch (Exception ex)
            {
                string err = ex.Message.Replace("\"", "'").Replace("\r", " ").Replace("\n", " ");
                context.Response.Write("{\"success\":false,\"message\":\"" + err + "\"}");
            }
        }

        public bool IsReusable { get { return false; } }
    }
}