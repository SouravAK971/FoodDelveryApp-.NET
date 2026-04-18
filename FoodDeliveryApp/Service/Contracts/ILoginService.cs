using System.Collections.Generic;
using System.ServiceModel;

namespace FoodDelivery.Service
{
    [ServiceContract]
    public interface ILoginService
    {
        [OperationContract]
        bool PlaceOrder(
                        string fullName,
                        string phone,
                        string address,
                        string paymentMethod,
                        string cartJson
                                        );

        [OperationContract]
        Dictionary<string, int> GetOrdersByPaymentMethod();


    }
}
