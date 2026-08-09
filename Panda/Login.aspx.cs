using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Panda
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void loginButton_Click(object sender, EventArgs e)
        {
            string emailAddress = loginEmail.Text;
            string password = loginPassword.Text;

            string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                using (SqlCommand command = new SqlCommand("SELECT * FROM Users WHERE EmailAddress = @EmailAddress AND Password = @Password", connection))
                {
                    command.Parameters.AddWithValue("@EmailAddress", emailAddress);
                    command.Parameters.AddWithValue("@Password", password);

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (reader.HasRows)
                        {
                            while (reader.Read())
                            {
                                Session["UserID"] = reader["UserID"].ToString();
                                Session["FirstName"] = reader["FirstName"].ToString();
                                Session["LastName"] = reader["LastName"].ToString();
                                Session["EmailAddress"] = reader["EmailAddress"].ToString();
                            }
                            Response.Redirect("Home.aspx");
                        }
                        else
                        {
                            // Show an error message if the login is unsuccessful
                            loginError.Visible = true;
                        }
                    }
                }
            }
        }
    }
}