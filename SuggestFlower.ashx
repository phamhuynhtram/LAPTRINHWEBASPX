<%@ WebHandler Language="C#" Class="HuynhTramFlowers.SuggestFlower" %>
<%@ Assembly Name="System.Net.Http, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" %>

using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Web;
using System.Web.Script.Serialization;
using HuynhTramFlowers.Data;
using HuynhTramFlowers.Models;

namespace HuynhTramFlowers
{
    public class SuggestFlower : IHttpHandler
    {
        private static readonly HttpClient _httpClient = new HttpClient(new HttpClientHandler { UseProxy = false })
        {
            Timeout = TimeSpan.FromSeconds(15)
        };

        private static readonly string[] StopWords = new[]
        {
            "toi", "minh", "em", "anh", "chi", "ban", "shop", "tiem", "can", "muon", "tim", "mua", "tang", "dat",
            "cho", "mot", "bo", "hoa", "mau", "loai", "gia", "tam", "khoang", "duoi", "tren", "tu", "den", "tro",
            "len", "xuong", "khong", "qua", "nho", "lon", "hon", "la", "co", "nao", "dep", "sang", "xin", "goi",
            "y", "tu", "van", "giup", "voi", "nhe", "a", "nha", "duoc", "tong", "sac", "dip", "ngay", "nghia",
            "nguoi", "trieu", "tr", "nghin", "ngan", "k", "vnd", "dong", "d", "gi", "the", "sao", "ve"
        };

        private static readonly Dictionary<string, string[]> KeywordSynonyms = new Dictionary<string, string[]>
        {
            { "sinh nhat", new[] { "sinh nhat", "birthday", "sn", "tuoi moi" } },
            { "khai truong", new[] { "khai truong", "chuc mung", "phat tai", "tan gia", "thanh cong", "ke hoa" } },
            { "tinh yeu", new[] { "tinh yeu", "nguoi yeu", "valentine", "lang man", "yeu thuong", "to tinh", "cau hon", "ky niem", "vo", "ban gai" } },
            { "ky niem", new[] { "ky niem", "anniversary", "ngay cuoi", "tinh yeu" } },
            { "chia buon", new[] { "chia buon", "tang le", "vieng", "thanh kinh" } },
            { "tot nghiep", new[] { "tot nghiep", "ra truong", "chuc mung", "huong duong" } },
            { "cam on", new[] { "cam on", "tri an", "thay co", "me", "20/10", "8/3" } },
            { "do", new[] { "do", "rouge", "burgundy", "nhung", "red", "tham" } },
            { "hong", new[] { "hong", "pink", "pastel", "phan", "dao" } },
            { "trang", new[] { "trang", "white", "tinh khoi", "kem", "sua" } },
            { "vang", new[] { "vang", "yellow", "gold", "huong duong", "nang" } },
            { "tim", new[] { "tim", "purple", "lavender", "oai huong" } },
            { "cam", new[] { "cam", "orange", "san ho", "chay" } },
            { "xanh", new[] { "xanh", "blue", "green", "cam tu cau" } },
            { "hoa hong", new[] { "hoa hong", "rose", "ohara", "ecuador", "juliet" } },
            { "huong duong", new[] { "huong duong", "sunflower", "mat troi" } },
            { "tulip", new[] { "tulip", "uat kim huong" } },
            { "baby", new[] { "baby", "bi", "gypso" } },
            { "lan", new[] { "lan", "ho diep", "orchid" } },
            { "mau don", new[] { "mau don", "peony" } },
            { "cam tu cau", new[] { "cam tu cau", "hydrangea" } },
            { "cuc", new[] { "cuc", "tana", "mau don", "ping pong" } }
        };

        public void ProcessRequest(HttpContext context)
        {
            context.Response.ContentType = "application/json; charset=utf-8";
            context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
            context.Response.Cache.SetNoStore();
            context.Response.Headers["Cache-Control"] = "no-store, no-cache, must-revalidate";
            context.Response.Headers["Pragma"] = "no-cache";

            var js = new JavaScriptSerializer();

            try
            {
                string rawQuery = (context.Request.QueryString["q"] ?? context.Request.Form["q"] ?? "").Trim();
                var dal = new BoHoaDAL();
                List<BoHoa> allBouquets = dal.GetAll() ?? new List<BoHoa>();

                if (allBouquets.Count == 0)
                {
                    context.Response.Write(js.Serialize(new
                    {
                        success = true,
                        matched = false,
                        message = "Hiện tại bộ sưu tập đang được nghệ nhân cập nhật. Bạn hãy nhắn trực tiếp cho shop để được tư vấn mẫu hoa thiết kế riêng nhé!",
                        items = new object[0]
                    }));
                    return;
                }

                string apiKey = (ConfigurationManager.AppSettings["GeminiApiKey"] ?? "").Trim();
                string debugError = "";
                if (string.IsNullOrEmpty(apiKey))
                {
                    debugError = "GeminiApiKey is empty in Web.config";
                }
                else if (!string.IsNullOrEmpty(rawQuery))
                {
                    object geminiResult = TrySuggestWithGemini(apiKey, rawQuery, allBouquets, js, out debugError);
                    if (geminiResult != null)
                    {
                        context.Response.Write(js.Serialize(geminiResult));
                        return;
                    }
                }

                object fallbackResult = BuildFallbackResponse(rawQuery, allBouquets, dal, debugError);
                context.Response.Write(js.Serialize(fallbackResult));
            }
            catch (Exception ex)
            {
                context.Response.Write(js.Serialize(new
                {
                    success = true,
                    matched = false,
                    message = "Hệ thống gợi ý tạm thời bận. Bạn vui lòng bấm \"Nhắn trực tiếp cho shop\" để nghệ nhân HAUTE hỗ trợ ngay nhé!",
                    items = new object[0],
                    debugError = ex.GetType().Name + ": " + ex.Message
                }));
            }
        }

        private static object TrySuggestWithGemini(string apiKey, string rawQuery, List<BoHoa> allBouquets, JavaScriptSerializer js, out string debugError)
        {
            debugError = "";
            try
            {
                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;
                ServicePointManager.DefaultConnectionLimit = 10;

                var catalogBuilder = new StringBuilder();
                foreach (var b in allBouquets.Take(25))
                {
                    catalogBuilder.Append(b.MaBoHoa)
                        .Append("|")
                        .Append((b.TenBoHoa ?? "").Trim())
                        .Append("|")
                        .Append(Math.Round(b.GiaHienTai))
                        .Append("\n");
                }

                string prompt =
                    "Bạn là nhân viên tư vấn nhiệt tình, am hiểu về hoa của tiệm hoa cao cấp HAUTE Flowers.\n" +
                    "Hãy trả lời ngắn gọn, tự nhiên, thân thiện bằng tiếng Việt cho MỌI câu hỏi của khách hàng (kể cả khi khách chỉ gọi 'bạn ơi', chào hỏi, cảm ơn, hỏi kiến thức về các loài hoa như 'hoa gì nở rộ 4 mùa', hỏi ý nghĩa hoa, mẹo chăm hoa hay nhờ gợi ý mua bó hoa).\n" +
                    "Danh sách bó hoa thật trong cửa hàng (định dạng: ID|Ten|Gia VND):\n" +
                    catalogBuilder.ToString() +
                    "\nQUY TẮC BẮT BUỘC:\n" +
                    "1. CHỈ gắn 'ids' (tối đa 3 ID có thật trong danh sách trên) khi khách có nhu cầu tìm, chọn hoặc mua bó hoa. Tuyệt đối KHÔNG tự bịa tên hoa hay giá tiền.\n" +
                    "2. Nếu khách chỉ trò chuyện bình thường hoặc hỏi kiến thức chung về hoa mà không hỏi mua bó hoa cụ thể, hãy trả lời tự nhiên và để \"ids\": [], \"matched\": true.\n" +
                    "3. Nếu khách hỏi mua hoa nhưng không có mẫu nào trong danh sách khớp yêu cầu, để \"matched\": false, \"ids\": [] và gợi ý khách bấm \"Nhắn trực tiếp cho shop\" để nghệ nhân thiết kế riêng.\n" +
                    "4. Chỉ trả về DUY NHẤT 1 đối tượng JSON hợp lệ: {\"message\": \"...\", \"ids\": [], \"matched\": true}\n\n" +
                    "Câu hỏi của khách: " + rawQuery;

                var payload = new
                {
                    contents = new[]
                    {
                        new
                        {
                            parts = new[]
                            {
                                new { text = prompt }
                            }
                        }
                    },
                    generationConfig = new
                    {
                        temperature = 0.4,
                        maxOutputTokens = 250
                    }
                };

                string endpoint = "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent?key=" + Uri.EscapeDataString(apiKey);
                string jsonBody = js.Serialize(payload);
                string rawResponse;
                using (var content = new StringContent(jsonBody, Encoding.UTF8, "application/json"))
                using (var response = Task.Run(() => _httpClient.PostAsync(endpoint, content)).GetAwaiter().GetResult())
                {
                    rawResponse = Task.Run(() => response.Content.ReadAsStringAsync()).GetAwaiter().GetResult();
                    if (!response.IsSuccessStatusCode)
                    {
                        debugError = "HTTP " + ((int)response.StatusCode) + " " + response.ReasonPhrase + ": " + rawResponse;
                        return null;
                    }
                }

                var root = js.Deserialize<Dictionary<string, object>>(rawResponse);
                if (root == null || !root.ContainsKey("candidates")) { debugError = "Missing candidates in Gemini response"; return null; }

                var candidates = root["candidates"] as ArrayList;
                if (candidates == null || candidates.Count == 0) { debugError = "Empty candidates in Gemini response"; return null; }

                var firstCand = candidates[0] as Dictionary<string, object>;
                if (firstCand == null || !firstCand.ContainsKey("content")) { debugError = "Missing content in Gemini candidate"; return null; }

                var contentObj = firstCand["content"] as Dictionary<string, object>;
                if (contentObj == null || !contentObj.ContainsKey("parts")) { debugError = "Missing parts in Gemini content"; return null; }

                var parts = contentObj["parts"] as ArrayList;
                if (parts == null || parts.Count == 0) { debugError = "Empty parts in Gemini content"; return null; }

                var firstPart = parts[0] as Dictionary<string, object>;
                if (firstPart == null || !firstPart.ContainsKey("text") || firstPart["text"] == null) { debugError = "Missing text in Gemini part"; return null; }

                string aiText = firstPart["text"].ToString().Trim();
                aiText = StripMarkdownJsonFence(aiText);

                int jsonStart = aiText.IndexOf('{');
                int jsonEnd = aiText.LastIndexOf('}');
                if (jsonStart < 0 || jsonEnd <= jsonStart) { debugError = "Gemini text is not JSON: " + aiText; return null; }
                aiText = aiText.Substring(jsonStart, jsonEnd - jsonStart + 1);

                var parsed = js.Deserialize<Dictionary<string, object>>(aiText);
                if (parsed == null) { debugError = "Failed to deserialize Gemini JSON"; return null; }

                string message = parsed.ContainsKey("message") && parsed["message"] != null
                    ? parsed["message"].ToString().Trim()
                    : "";
                if (string.IsNullOrEmpty(message)) { debugError = "Empty message in Gemini JSON"; return null; }

                bool matched = true;
                if (parsed.ContainsKey("matched") && parsed["matched"] != null)
                {
                    bool.TryParse(parsed["matched"].ToString(), out matched);
                }

                var byId = allBouquets.ToDictionary(b => b.MaBoHoa, b => b);
                var selected = new List<BoHoa>();
                var seenIds = new HashSet<int>();

                if (parsed.ContainsKey("ids") && parsed["ids"] is ArrayList)
                {
                    foreach (object idObj in (ArrayList)parsed["ids"])
                    {
                        if (selected.Count >= 3) break;
                        int id;
                        if (idObj != null && int.TryParse(idObj.ToString(), out id) && byId.ContainsKey(id) && !seenIds.Contains(id))
                        {
                            seenIds.Add(id);
                            selected.Add(byId[id]);
                        }
                    }
                }

                return new
                {
                    success = true,
                    matched = matched,
                    message = message,
                    items = MapBouquetItems(selected),
                    debugError = ""
                };
            }
            catch (Exception ex)
            {
                Exception inner = ex.InnerException ?? ex;
                if (ex is TaskCanceledException || inner is TaskCanceledException)
                {
                    debugError = "TIMEOUT_15S: " + inner.Message;
                }
                else
                {
                    debugError = inner.GetType().Name + ": " + inner.Message;
                }
                return null;
            }
        }

        private static string StripMarkdownJsonFence(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return "";
            string cleaned = Regex.Replace(text.Trim(), @"^```(?:json)?\s*", "", RegexOptions.IgnoreCase);
            cleaned = Regex.Replace(cleaned, @"\s*```$", "");
            return cleaned.Trim();
        }

        private static object BuildFallbackResponse(string rawQuery, List<BoHoa> allBouquets, BoHoaDAL dal, string debugError)
        {
            string normalizedQuery = NormalizeText(rawQuery);

            if (IsGreetingOnly(normalizedQuery))
            {
                return new
                {
                    success = true,
                    matched = true,
                    message = "Chào bạn! HAUTE Flowers rất vui được đồng hành cùng bạn. Bạn đang tìm hoa cho dịp nào, tông màu gì hay ngân sách khoảng bao nhiêu để mình gợi ý ngay nhé?",
                    items = new object[0],
                    debugError = debugError
                };
            }

            if (IsThanksOnly(normalizedQuery))
            {
                return new
                {
                    success = true,
                    matched = true,
                    message = "Cảm ơn bạn rất nhiều! Nếu cần HAUTE Flowers tư vấn thêm mẫu hoa hoặc thiết kế riêng, bạn cứ nhắn bất cứ lúc nào nhé.",
                    items = new object[0],
                    debugError = debugError
                };
            }

            decimal? minPrice;
            decimal? maxPrice;
            ExtractPriceRange(normalizedQuery, out minPrice, out maxPrice);

            List<string> searchTerms = ExtractSearchTerms(normalizedQuery);
            bool hasPriceFilter = minPrice.HasValue || maxPrice.HasValue;
            bool hasTerms = searchTerms.Count > 0;
            bool isMeaningQuery = normalizedQuery.Contains("y nghia") || normalizedQuery.Contains("tuong trung");
            bool hasShoppingIntent = hasPriceFilter || HasFlowerShoppingIntent(normalizedQuery);

            var scored = new List<Tuple<BoHoa, int>>();

            foreach (var b in allBouquets)
            {
                decimal price = b.GiaHienTai;
                if (minPrice.HasValue && price < minPrice.Value) continue;
                if (maxPrice.HasValue && price > maxPrice.Value) continue;

                int score = 0;
                if (hasTerms)
                {
                    string nameNorm = NormalizeText(b.TenBoHoa);
                    string catNorm = NormalizeText(b.TenDanhMuc);
                    string dipNorm = NormalizeText(b.DipPhuHop);
                    string shortNorm = NormalizeText(b.MoTaNgan);
                    string meaningNorm = NormalizeText(b.YNghiaTongThe);
                    string detailNorm = NormalizeText(b.MoTaChiTiet);
                    string tagNorm = NormalizeText(b.Nhan);

                    foreach (var term in searchTerms)
                    {
                        if (nameNorm.Contains(term)) score += 6;
                        if (dipNorm.Contains(term)) score += 5;
                        if (catNorm.Contains(term)) score += 4;
                        if (meaningNorm.Contains(term)) score += isMeaningQuery ? 7 : 3;
                        if (shortNorm.Contains(term)) score += 3;
                        if (detailNorm.Contains(term)) score += 2;
                        if (tagNorm.Contains(term)) score += 2;
                    }

                    if (score == 0) continue;
                }
                else if (hasPriceFilter)
                {
                    score = 1;
                }
                else
                {
                    continue;
                }

                scored.Add(Tuple.Create(b, score));
            }

            List<BoHoa> selected;
            bool matched;
            string replyMessage;

            if (scored.Count > 0)
            {
                matched = true;
                selected = scored
                    .OrderByDescending(x => x.Item2)
                    .ThenByDescending(x => x.Item1.SoLuotBan)
                    .ThenByDescending(x => x.Item1.MaBoHoa)
                    .Take(3)
                    .Select(x => x.Item1)
                    .ToList();

                if (isMeaningQuery && !string.IsNullOrWhiteSpace(selected[0].YNghiaTongThe))
                {
                    replyMessage = selected[0].TenBoHoa + " mang ý nghĩa: " + selected[0].YNghiaTongThe.Trim() + ". Dưới đây là các mẫu hoa phù hợp để bạn tham khảo:";
                }
                else
                {
                    replyMessage = "HAUTE Flowers gợi ý " + selected.Count + " bó hoa phù hợp nhất với yêu cầu của bạn:";
                }
            }
            else if (hasShoppingIntent)
            {
                matched = false;
                var featured = dal.GetFeatured(3);
                if (featured != null && featured.Count > 0)
                {
                    selected = featured.Take(3).ToList();
                }
                else
                {
                    selected = allBouquets
                        .OrderByDescending(b => b.SoLuotBan)
                        .ThenByDescending(b => b.MaBoHoa)
                        .Take(3)
                        .ToList();
                }

                replyMessage = "Hiện chưa có mẫu khớp hoàn toàn với yêu cầu này. HAUTE gửi bạn 3 mẫu nổi bật tham khảo, hoặc bạn bấm \"Nhắn trực tiếp cho shop\" để nghệ nhân thiết kế riêng nhé!";
            }
            else
            {
                matched = true;
                selected = new List<BoHoa>();
                replyMessage = "Mình luôn sẵn sàng hỗ trợ bạn! Bạn có thể cho mình biết dịp tặng, tông màu hoặc ngân sách để mình gợi ý bó hoa phù hợp, hoặc bấm \"Nhắn trực tiếp cho shop\" để trò chuyện với nghệ nhân HAUTE nhé.";
            }

            return new
            {
                success = true,
                matched = matched,
                message = replyMessage,
                items = MapBouquetItems(selected),
                debugError = debugError
            };
        }

        private static bool HasFlowerShoppingIntent(string q)
        {
            if (string.IsNullOrWhiteSpace(q)) return false;
            return Regex.IsMatch(q, @"(mua|dat|tang|chon|tim|goi y|tu van|bo hoa|mau hoa|gia|sinh nhat|khai truong|tinh yeu|ky niem|chia buon|tot nghiep|chuc mung|valentine|8/3|20/10|nguoi yeu|tang me|ban gai|tong |mau )");
        }

        private static bool IsGreetingOnly(string q)
        {
            if (string.IsNullOrWhiteSpace(q)) return false;
            return Regex.IsMatch(q, @"^(xin chao|chao|chao shop|chao ban|hello|hi|hey|alo|oi|ban oi|shop oi|ad oi|admin oi|em oi|anh oi|chi oi|haute oi)(\s+(shop|ban|ad|admin|haute|oi|a|nha|nhe))?[\!\.\?\s]*$");
        }

        private static bool IsThanksOnly(string q)
        {
            if (string.IsNullOrWhiteSpace(q)) return false;
            return Regex.IsMatch(q, @"^(cam on|thank|thanks|thank you|tks|da cam on)(\s+(shop|ban|nhieu|ad|haute))?[\!\.\?]*$");
        }

        private static List<object> MapBouquetItems(List<BoHoa> list)
        {
            var vi = new CultureInfo("vi-VN");
            var items = new List<object>();
            foreach (var b in list)
            {
                items.Add(new
                {
                    id = b.MaBoHoa,
                    ten = b.TenBoHoa ?? "",
                    gia = b.GiaHienTai,
                    giaFormatted = string.Format(vi, "{0:#,##0}đ", b.GiaHienTai),
                    hinhAnh = ResolveImagePath(b.HinhAnhChinh),
                    url = VirtualPathUtility.ToAbsolute("~/FlowerDetail.aspx") + "?id=" + b.MaBoHoa
                });
            }
            return items;
        }

        private static string ResolveImagePath(string rawPath)
        {
            if (string.IsNullOrWhiteSpace(rawPath))
            {
                return VirtualPathUtility.ToAbsolute("~/Content/images/placeholder.jpg");
            }
            string p = rawPath.Trim();
            if (p.StartsWith("http://", StringComparison.OrdinalIgnoreCase) || p.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
            {
                return p;
            }
            if (p.StartsWith("~/"))
            {
                return VirtualPathUtility.ToAbsolute(p);
            }
            if (p.StartsWith("/"))
            {
                return p;
            }
            return VirtualPathUtility.ToAbsolute("~/" + p.TrimStart('/'));
        }

        private static string NormalizeText(string input)
        {
            if (string.IsNullOrWhiteSpace(input)) return "";
            string s = input.ToLowerInvariant().Replace('đ', 'd');
            string formD = s.Normalize(NormalizationForm.FormD);
            var sb = new StringBuilder(formD.Length);
            foreach (char ch in formD)
            {
                if (CharUnicodeInfo.GetUnicodeCategory(ch) != UnicodeCategory.NonSpacingMark)
                {
                    sb.Append(ch);
                }
            }
            string cleaned = sb.ToString().Normalize(NormalizationForm.FormC);
            cleaned = Regex.Replace(cleaned, @"\s+", " ").Trim();
            return cleaned;
        }

        private static decimal ParsePriceToken(string numStr, string unit)
        {
            string normalizedNum = (numStr ?? "").Replace(",", ".").Trim();
            string u = (unit ?? "").Trim().ToLowerInvariant();

            if (string.IsNullOrEmpty(u))
            {
                string digitsOnly = normalizedNum.Replace(".", "");
                decimal plain;
                if (decimal.TryParse(digitsOnly, NumberStyles.Any, CultureInfo.InvariantCulture, out plain))
                {
                    if (plain > 0 && plain < 1000) return plain * 1000m;
                    return plain;
                }
                return 0;
            }

            decimal val;
            if (!decimal.TryParse(normalizedNum, NumberStyles.Any, CultureInfo.InvariantCulture, out val))
            {
                return 0;
            }

            if (u == "tr" || u == "trieu" || u == "m")
            {
                return val * 1000000m;
            }
            if (u == "k" || u == "nghin" || u == "ngan")
            {
                return val * 1000m;
            }
            return val;
        }

        private static void ExtractPriceRange(string q, out decimal? minPrice, out decimal? maxPrice)
        {
            minPrice = null;
            maxPrice = null;
            if (string.IsNullOrWhiteSpace(q)) return;

            string numPat = @"(\d+(?:[.,]\d+)?)\s*(trieu|tr|nghin|ngan|k|m|vnd|dong|d)?";

            Match rangeMatch = Regex.Match(q, @"(?:tu\s+)?" + numPat + @"\s*(?:den|toi|-|~)\s*" + numPat);
            if (rangeMatch.Success)
            {
                string u1 = rangeMatch.Groups[2].Value;
                string u2 = rangeMatch.Groups[4].Value;
                if (string.IsNullOrEmpty(u1) && !string.IsNullOrEmpty(u2)) u1 = u2;
                decimal v1 = ParsePriceToken(rangeMatch.Groups[1].Value, u1);
                decimal v2 = ParsePriceToken(rangeMatch.Groups[3].Value, u2);
                if (v1 > 0 && v2 > 0)
                {
                    minPrice = Math.Min(v1, v2);
                    maxPrice = Math.Max(v1, v2);
                    return;
                }
            }

            Match underMatch = Regex.Match(q, @"(?:duoi|nho hon|toi da|khong qua|<=|<)\s*" + numPat);
            if (underMatch.Success)
            {
                decimal v = ParsePriceToken(underMatch.Groups[1].Value, underMatch.Groups[2].Value);
                if (v > 0) maxPrice = v;
            }

            Match overMatch = Regex.Match(q, @"(?:tren|lon hon|toi thieu|tu|>=|>)\s*" + numPat);
            if (overMatch.Success)
            {
                decimal v = ParsePriceToken(overMatch.Groups[1].Value, overMatch.Groups[2].Value);
                if (v > 0) minPrice = v;
            }

            if (!minPrice.HasValue && !maxPrice.HasValue)
            {
                Match aroundMatch = Regex.Match(q, @"(?:tam|khoang)\s*" + numPat);
                if (aroundMatch.Success)
                {
                    decimal v = ParsePriceToken(aroundMatch.Groups[1].Value, aroundMatch.Groups[2].Value);
                    if (v > 0)
                    {
                        minPrice = Math.Floor(v * 0.8m);
                        maxPrice = Math.Ceiling(v * 1.2m);
                    }
                }
            }
        }

        private static List<string> ExtractSearchTerms(string normalizedQuery)
        {
            var terms = new HashSet<string>();
            if (string.IsNullOrWhiteSpace(normalizedQuery)) return new List<string>();

            foreach (var kv in KeywordSynonyms)
            {
                bool matchedGroup = false;
                if (normalizedQuery.Contains(kv.Key))
                {
                    matchedGroup = true;
                }
                else
                {
                    foreach (var syn in kv.Value)
                    {
                        if (syn.Length >= 2 && Regex.IsMatch(normalizedQuery, @"(?:^|\s)" + Regex.Escape(syn) + @"(?:$|\s)"))
                        {
                            matchedGroup = true;
                            break;
                        }
                    }
                }

                if (matchedGroup)
                {
                    terms.Add(kv.Key);
                    foreach (var syn in kv.Value)
                    {
                        terms.Add(syn);
                    }
                }
            }

            string withoutPrices = Regex.Replace(normalizedQuery, @"\d+(?:[.,]\d+)?\s*(?:trieu|tr|nghin|ngan|k|m|vnd|dong|d)?", " ");
            string[] tokens = Regex.Split(withoutPrices, @"[^a-z0-9]+");
            var stopSet = new HashSet<string>(StopWords);

            foreach (var tok in tokens)
            {
                if (tok.Length >= 2 && !stopSet.Contains(tok))
                {
                    terms.Add(tok);
                }
            }

            return terms.ToList();
        }

        public bool IsReusable { get { return false; } }
    }
}
