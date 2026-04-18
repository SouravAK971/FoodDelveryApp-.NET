using FoodDeliveryApp.LoginServiceRef;
using System;
using System.Web.Script.Serialization;

namespace FoodHouse
{
    public partial class OrdersGraph : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGraph();
            }
        }

        private void LoadGraph()
        {
            var client = new LoginServiceClient();

            try
            {
                var data = client.GetOrdersByPaymentMethod();

                var js = new JavaScriptSerializer();
                hfChartData.Value = js.Serialize(data);
            }
            finally
            {
                try { client.Close(); } catch { client.Abort(); }
            }
        }
    }
}
