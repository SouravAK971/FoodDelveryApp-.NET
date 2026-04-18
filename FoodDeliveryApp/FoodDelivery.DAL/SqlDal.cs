using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Web.Script.Serialization;

namespace FoodDelivery.DAL
{
    public class SqlDal : AbstractDalBase, IDal
    {
        public bool PlaceOrder(
            string fullName,
            string phone,
            string address,
            string paymentMethod,
            string cartJson)
                {
            var js = new JavaScriptSerializer();
            var items = js.Deserialize<List<CartItem>>(cartJson);

            if (items == null || items.Count == 0)
                return false;

            return ExecuteWithConnection<bool>(conn =>
            {
                using (var tx = conn.BeginTransaction())
                {
                    try
                    {
                        // Insert Order
                        string insertOrder = @"
                    INSERT INTO Orders (FullName, Phone, Address, PaymentMethod, CreatedDate)
                    VALUES (@FullName, @Phone, @Address, @PaymentMethod, @CreatedDate);
                    SELECT CAST(SCOPE_IDENTITY() AS INT);";

                        int orderId;
                        using (var cmd = new SqlCommand(insertOrder, conn, tx))
                        {
                            cmd.Parameters.AddWithValue("@FullName", fullName);
                            cmd.Parameters.AddWithValue("@Phone", phone);
                            cmd.Parameters.AddWithValue("@Address", address);
                            cmd.Parameters.AddWithValue("@PaymentMethod", paymentMethod);
                            cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                            orderId = Convert.ToInt32(cmd.ExecuteScalar());
                        }

                        // Insert OrderItems
                        string insertItem = @"
                    INSERT INTO OrderItems
                    (OrderId, ItemId, ItemName, UnitPrice, Quantity, Subtotal)
                    VALUES
                    (@OrderId, @ItemId, @ItemName, @UnitPrice, @Quantity, @Subtotal);";

                        foreach (var it in items)
                        {
                            using (var cmd = new SqlCommand(insertItem, conn, tx))
                            {
                                cmd.Parameters.AddWithValue("@OrderId", orderId);
                                cmd.Parameters.AddWithValue("@ItemId", it.id ?? (object)DBNull.Value);
                                cmd.Parameters.AddWithValue("@ItemName", it.name);
                                cmd.Parameters.AddWithValue("@UnitPrice", it.unitPrice);
                                cmd.Parameters.AddWithValue("@Quantity", it.quantity);
                                cmd.Parameters.AddWithValue("@Subtotal", it.unitPrice * it.quantity);
                                cmd.ExecuteNonQuery();
                            }
                        }

                        tx.Commit();
                        return true;
                    }
                    catch (Exception ex)
                    {
                        tx.Rollback();
                        throw;
                        //ErrorLogger.Log(conn, ex);
                        //return false;
                    }
                }
            });
        }

        public Dictionary<string, int> GetOrdersByPaymentMethod()
        {
            return ExecuteWithConnection<Dictionary<string, int>>(conn =>
            {
                try
                {
                    var result = new Dictionary<string, int>();

                    string sql = @"
                SELECT PaymentMethod, COUNT(*) AS Total
                FROM Orders
                GROUP BY PaymentMethod";

                    using (var cmd = new SqlCommand(sql, conn))
                    using (var rdr = cmd.ExecuteReader())
                    {
                        while (rdr.Read())
                        {
                            string method = rdr["PaymentMethod"].ToString();
                            int total = Convert.ToInt32(rdr["Total"]);
                            result.Add(method, total);
                        }
                    }

                    return result;
                }
                catch (Exception ex)
                {
                    ErrorLogger.Log(conn, ex);
                    return new Dictionary<string, int>();
                }
            });
        }


        private class CartItem
        {
            public object id { get; set; }
            public string name { get; set; }
            public decimal unitPrice { get; set; }
            public int quantity { get; set; }
        }

    }
}
