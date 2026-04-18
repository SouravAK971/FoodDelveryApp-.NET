using System;
using System.Data.SqlClient;

namespace FoodDelivery.DAL
{
    public static class ErrorLogger
    {
        public static void Log(SqlConnection conn, Exception ex)
        {
            string sql = @"INSERT INTO ErrorLog
                           (Message, StackTrace, Source, CreatedDate)
                           VALUES (@Message, @StackTrace, @Source, @CreatedDate)";

            using (var cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.AddWithValue("@Message", ex.Message);
                cmd.Parameters.AddWithValue("@StackTrace", ex.StackTrace ?? "");
                cmd.Parameters.AddWithValue("@Source", ex.Source ?? "");
                cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);
                cmd.ExecuteNonQuery();
            }
        }
    }
}
