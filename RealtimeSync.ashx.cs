using System;
using System.Threading;
using System.Web;
using System.Web.Caching;
using System.Web.Script.Serialization;
using System.Web.SessionState;

namespace HuynhTramFlowers
{
    public class RealtimeSync : IHttpHandler, IRequiresSessionState
    {
        private static long _ordersVersion = 0;
        private static long _messagesVersion = 0;
        private static long _adminSupportVersion = 0;
        private static long _gardenTalkVersion = 0;
        private static long _adminCommunityVersion = 0;
        private static long _catalogVersion = 0;

        private const string FlowerVersionKey = "HAUTE_FLOWER_VERSION";
        private const string OrderNotifyPrefix = "HAUTE_ORDER_NOTIFY_";
        private const string AdminOrderVerKey = "HAUTE_ADMIN_ORDER_VER";
        private const string AdminOrderNotifyKey = "HAUTE_ADMIN_ORDER_NOTIFY";
        private const string AdminSupportVerKey = "HAUTE_ADMIN_SUPPORT_VER";
        private const string AdminCommunityVerKey = "HAUTE_ADMIN_COMMUNITY_VER";
        private const string CommunityVerKey = "HAUTE_COMMUNITY_VER";
        private const string CatalogVerKey = "HAUTE_CATALOG_VER";

        public static void NotifyFlowerUpdated()
        {
            string ver = Interlocked.Increment(ref _catalogVersion).ToString();
            HttpRuntime.Cache.Insert(
                FlowerVersionKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
            HttpRuntime.Cache.Insert(
                CatalogVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyCatalogUpdated()
        {
            NotifyFlowerUpdated();
        }

        public static long GetGardenTalkVersion()
        {
            return Interlocked.Read(ref _gardenTalkVersion);
        }

        public static void NotifyCommunityUpdated()
        {
            string ver = Interlocked.Increment(ref _gardenTalkVersion).ToString();
            HttpRuntime.Cache.Insert(
                CommunityVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyOrdersUpdated()
        {
            string ver = Interlocked.Increment(ref _ordersVersion).ToString();
            HttpRuntime.Cache.Insert(
                AdminOrderVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyMessagesUpdated()
        {
            string ver = Interlocked.Increment(ref _messagesVersion).ToString();
            HttpRuntime.Cache.Insert(
                AdminSupportVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyAdminNewOrder(string orderCode)
        {
            string code = (orderCode ?? "").Trim().TrimStart('#');
            string message = string.IsNullOrEmpty(code)
                ? "Khách hàng vừa đặt đơn hàng mới!"
                : "Khách hàng vừa đặt đơn mới #" + code + "!";

            NotifyOrdersUpdated();

            HttpRuntime.Cache.Insert(
                AdminOrderNotifyKey,
                new
                {
                    id = Guid.NewGuid().ToString("N"),
                    type = "NEW_ORDER",
                    orderCode = code,
                    message = message,
                    timestamp = DateTime.UtcNow.Ticks
                },
                null,
                DateTime.UtcNow.AddMinutes(15),
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyAdminOrderCancelled(string orderCode)
        {
            string code = (orderCode ?? "").Trim().TrimStart('#');
            string message = string.IsNullOrEmpty(code)
                ? "Khách hàng vừa hủy một đơn hàng!"
                : "Khách hàng vừa hủy đơn #" + code + "!";

            NotifyOrdersUpdated();

            HttpRuntime.Cache.Insert(
                AdminOrderNotifyKey,
                new
                {
                    id = Guid.NewGuid().ToString("N"),
                    type = "CANCEL_ORDER",
                    orderCode = code,
                    message = message,
                    timestamp = DateTime.UtcNow.Ticks
                },
                null,
                DateTime.UtcNow.AddMinutes(15),
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyAdminSupportMessage()
        {
            NotifyMessagesUpdated();
            Interlocked.Increment(ref _adminSupportVersion);
        }

        public static void NotifyAdminCommunityUpdated()
        {
            string ver = Interlocked.Increment(ref _gardenTalkVersion).ToString();
            Interlocked.Increment(ref _adminCommunityVersion);
            HttpRuntime.Cache.Insert(
                AdminCommunityVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
            HttpRuntime.Cache.Insert(
                CommunityVerKey,
                ver,
                null,
                Cache.NoAbsoluteExpiration,
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        public static void NotifyOrderStatusChanged(int userId, string orderCode, string statusText, string message)
        {
            NotifyOrdersUpdated();

            if (userId <= 0) return;

            string displayStatus = FormatStatusText(statusText);
            string displayMessage = !string.IsNullOrWhiteSpace(message)
                ? message.Trim()
                : BuildStatusMessage(orderCode, statusText, displayStatus);

            var payload = new
            {
                id = Guid.NewGuid().ToString("N"),
                orderCode = orderCode ?? "",
                statusText = displayStatus,
                message = displayMessage,
                timestamp = DateTime.UtcNow.Ticks
            };

            HttpRuntime.Cache.Insert(
                OrderNotifyPrefix + userId,
                payload,
                null,
                DateTime.UtcNow.AddMinutes(15),
                Cache.NoSlidingExpiration,
                CacheItemPriority.Normal,
                null
            );
        }

        private static string FormatStatusText(string status)
        {
            switch ((status ?? "").Trim())
            {
                case "CHO_XAC_NHAN": return "Chờ xác nhận";
                case "DANG_CAM_HOA": return "Đang cắm hoa";
                case "DANG_GIAO": return "Đang giao hoa";
                case "HOAN_TAT": return "Hoàn tất";
                case "DA_HUY": return "Đã hủy";
                default: return status ?? "";
            }
        }

        private static string BuildStatusMessage(string orderCode, string rawStatus, string displayStatus)
        {
            string code = string.IsNullOrWhiteSpace(orderCode) ? "" : orderCode.Trim();
            switch ((rawStatus ?? "").Trim())
            {
                case "DANG_CAM_HOA":
                    return "Đơn hàng " + code + " đã được xác nhận và nghệ nhân đang cắm hoa!";
                case "DANG_GIAO":
                    return "Đơn hàng " + code + " đang trên đường giao đến bạn!";
                case "HOAN_TAT":
                    return "Đơn hàng " + code + " đã giao hoàn tất. Cảm ơn bạn đã chọn HAUTE Flowers!";
                case "DA_HUY":
                    return "Đơn hàng " + code + " đã được hủy.";
                default:
                    return "Đơn hàng " + code + " vừa chuyển sang trạng thái: " + displayStatus + ".";
            }
        }

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";
            context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
            context.Response.Cache.SetNoStore();
            context.Response.Headers["Cache-Control"] = "no-store, no-cache, must-revalidate";
            context.Response.Headers["Pragma"] = "no-cache";
            context.Response.Headers["Expires"] = "0";

            var serializer = new JavaScriptSerializer();

            long ordersVer = Interlocked.Read(ref _ordersVersion);
            long messagesVer = Interlocked.Read(ref _messagesVersion);
            long gardenTalkVer = Interlocked.Read(ref _gardenTalkVersion);
            long catalogVerNum = Interlocked.Read(ref _catalogVersion);

            string communityVer = gardenTalkVer.ToString();
            string catalogVer = catalogVerNum.ToString();

            if (context.Request.QueryString["admin"] == "1")
            {
                bool isAdmin = context.Session != null
                    && context.Session["User"] != null
                    && context.Session["UserRole"] != null
                    && context.Session["UserRole"].ToString() == "Admin";

                if (!isAdmin)
                {
                    context.Response.Write(serializer.Serialize(new
                    {
                        orders = 0L,
                        messages = 0L,
                        gardenTalk = 0L,
                        adminOrderVer = "0",
                        adminOrderNotify = (object)null,
                        adminSupportVer = "0",
                        adminCommunityVer = "0",
                        communityVer = "0",
                        catalogVer = "0"
                    }));
                    return;
                }

                string adminOrderVer = ordersVer.ToString();
                object adminOrderNotify = HttpRuntime.Cache[AdminOrderNotifyKey];
                string adminSupportVer = Interlocked.Read(ref _adminSupportVersion).ToString();
                string adminCommunityVer = Interlocked.Read(ref _adminCommunityVersion).ToString();

                context.Response.Write(serializer.Serialize(new
                {
                    orders = ordersVer,
                    messages = messagesVer,
                    gardenTalk = gardenTalkVer,
                    adminOrderVer = adminOrderVer,
                    adminOrderNotify = adminOrderNotify,
                    adminSupportVer = adminSupportVer,
                    adminCommunityVer = adminCommunityVer,
                    communityVer = communityVer,
                    catalogVer = catalogVer
                }));
                return;
            }

            string flowerVersion = catalogVer;

            object orderNotification = null;
            int userId = GetCurrentUserId(context);
            if (userId > 0)
            {
                orderNotification = HttpRuntime.Cache[OrderNotifyPrefix + userId];
            }

            context.Response.Write(serializer.Serialize(new
            {
                orders = ordersVer,
                messages = messagesVer,
                gardenTalk = gardenTalkVer,
                flowerVersion = flowerVersion,
                catalogVer = catalogVer,
                communityVer = communityVer,
                orderNotification = orderNotification
            }));
        }

        private int GetCurrentUserId(HttpContext context)
        {
            if (context.Session == null) return 0;

            if (context.Session["UserId"] != null)
            {
                int id;
                if (int.TryParse(context.Session["UserId"].ToString(), out id) && id > 0)
                {
                    return id;
                }
            }

            if (context.Session["User"] != null)
            {
                object userObj = context.Session["User"];
                var prop = userObj.GetType().GetProperty("MaNguoiDung");
                if (prop != null)
                {
                    object val = prop.GetValue(userObj, null);
                    int id;
                    if (val != null && int.TryParse(val.ToString(), out id) && id > 0)
                    {
                        return id;
                    }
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
