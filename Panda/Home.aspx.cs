using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Panda
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    using (SqlCommand command = new SqlCommand("SELECT * FROM Products", connection))
                    {
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            ProductRepeater.DataSource = reader;
                            ProductRepeater.DataBind();
                        }
                    }
                }
            }
        }
    }
}