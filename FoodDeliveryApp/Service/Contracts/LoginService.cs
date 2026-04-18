using FoodDelivery.DAL;
using System.Collections.Generic;

namespace FoodDelivery.Service
{
    public class LoginService : ILoginService
    {
        private readonly IDal _dal;

        public LoginService() : this(new SqlDal()) { }

        public LoginService(IDal dal) => _dal = dal;

        public bool PlaceOrder(
                    string fullName,
                    string phone,
                    string address,
                    string paymentMethod,
                    string cartJson)
                {
                    try
                    {
                        return _dal.PlaceOrder(fullName, phone, address, paymentMethod, cartJson);
                    }
                    catch
                    {
                        return false;
                    }
                }


        public Dictionary<string, int> GetOrdersByPaymentMethod()
        {
            return _dal.GetOrdersByPaymentMethod();
        }

    }
}
