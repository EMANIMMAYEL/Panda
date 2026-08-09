using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Panda
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void registerButton_Click(object sender, EventArgs e)
        {
            string firstName = fname.Text;
            string lastName = lname.Text;
            string emailAddress = email.Text;
            string password = yourpassword.Text;

            string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();
                using (SqlCommand command = new SqlCommand("SELECT COUNT(*) FROM Users WHERE EmailAddress = @EmailAddress", connection))
                {
                    command.Parameters.AddWithValue("@EmailAddress", emailAddress);
                    int userCount = (int)command.ExecuteScalar();

                    if (userCount > 0)
                    {
                        exists.Visible = true;
                    }
                    else
                    {
                        using (SqlCommand insertCommand = new SqlCommand("INSERT INTO Users (FirstName, LastName, EmailAddress, Password) VALUES (@FirstName, @LastName, @EmailAddress, @Password)", connection))
                        {
                            insertCommand.Parameters.AddWithValue("@FirstName", firstName);
                            insertCommand.Parameters.AddWithValue("@LastName", lastName);
                            insertCommand.Parameters.AddWithValue("@EmailAddress", emailAddress);
                            insertCommand.Parameters.AddWithValue("@Password", password);
                            insertCommand.ExecuteNonQuery();

                            newUser.Visible = true;
                        }
                    }
                }
            }
        }
    }
}