using System.Collections.Generic;

namespace FoodDelivery.DAL
{
    public interface IDal
    {
        bool PlaceOrder(
                string fullName,
                string phone,
                string address,
                string paymentMethod,
                string cartJson
            );

        Dictionary<string, int> GetOrdersByPaymentMethod();


    }
}
