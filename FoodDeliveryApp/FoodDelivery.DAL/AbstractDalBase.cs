using System;
using System.Configuration;
using System.Data.SqlClient;

namespace FoodDelivery.DAL
{
    public abstract class AbstractDalBase
    {
        protected string ConnectionString => ConfigurationManager.ConnectionStrings["FoodHouseDB"].ConnectionString;

        protected delegate T DbOperation<T>(SqlConnection conn);

        protected T ExecuteWithConnection<T>(DbOperation<T> op)
        {
            using (var conn = new SqlConnection(ConnectionString))
            {
                try
                {
                    conn.Open();
                    return op(conn);
                }
                catch (Exception)
                {
                    throw;
                }
            }
        }

        protected T ExecuteInTransaction<T>(Func<SqlConnection, SqlTransaction, T> op)
        {
            using (var conn = new SqlConnection(ConnectionString))
            {
                conn.Open();
                using (var tx = conn.BeginTransaction())
                {
                    try
                    {
                        var r = op(conn, tx);
                        tx.Commit();
                        return r;
                    }
                    catch
                    {
                        tx.Rollback();
                        throw;
                    }
                }
            }
        }
    }
}
