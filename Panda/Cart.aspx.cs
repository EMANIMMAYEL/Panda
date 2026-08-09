using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;

namespace Panda
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Cart"] != null)
                {
                    List<Product> cart = (List<Product>)Session["Cart"];
                    CartRepeater.DataSource = cart;
                    CartRepeater.DataBind();
                }
            }
            DataBind();
        }

        public decimal GetTotal()
        {
            if (Session["Cart"] != null)
            {
                List<Product> cart = (List<Product>)Session["Cart"];
                return cart.Sum(p => p.ProductPrice * p.Quantity);
            }
            return 0;
        }

        protected void PlaceOrderButton_Click(object sender, EventArgs e)
        {
            if (Session["FirstName"] != null) // Check if the user is logged in
            {
                string userID = Session["UserID"].ToString();
                string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    using (SqlCommand command = new SqlCommand("INSERT INTO Orders (UserID, OrderDate) OUTPUT INSERTED.OrderID VALUES (@UserID, @OrderDate)", connection))
                    {
                        command.Parameters.AddWithValue("@UserID", userID);
                        command.Parameters.AddWithValue("@OrderDate", DateTime.Now);
                        int orderID = (int)command.ExecuteScalar();

                        List<Product> cart = (List<Product>)Session["Cart"];
                        foreach (Product product in cart)
                        {
                            using (SqlCommand command2 = new SqlCommand("INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES (@OrderID, @ProductID, @Quantity)", connection))
                            {
                                command2.Parameters.AddWithValue("@OrderID", orderID);
                                command2.Parameters.AddWithValue("@ProductID", product.ProductID);
                                command2.Parameters.AddWithValue("@Quantity", product.Quantity);
                                command2.ExecuteNonQuery();
                            }
                        }

                        Session["Cart"] = null; // Clear the cart
                        Response.Redirect("Home.aspx");
                    }
                }
            }
            else
            {
                // Redirect the user to the login page
                Response.Redirect("Login.aspx");
            }
        }
    }
}