
using System;
using System.Configuration;
using System.Data.SqlClient;

namespace ExamAI2
{
    public class Database
    {
        private static readonly string connectionString =
            ConfigurationManager.ConnectionStrings["ExamAIConnection"].ConnectionString;

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(connectionString);
        }

        public static bool TestConnection()
        {
            try
            {
                using (SqlConnection con = GetConnection())
                {
                    con.Open();
                    return true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine(ex.Message);
                return false;
            }
        }
    }
}
