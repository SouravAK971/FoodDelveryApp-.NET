using System;
using System.Web;
using System.Web.UI;

namespace FoodHouse
{
    public class AuthBasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            ApplyNoCache(Response);
            base.OnInit(e);
        }

        protected static void ApplyNoCache(HttpResponse response)
        {
            response.Cache.SetCacheability(HttpCacheability.NoCache);
            response.Cache.SetNoStore();
            response.Cache.SetExpires(DateTime.UtcNow.AddDays(-1));
            response.Cache.SetMaxAge(TimeSpan.Zero);
            response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches);
            response.AddHeader("Pragma", "no-cache");
            response.AddHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        }
    }
}
