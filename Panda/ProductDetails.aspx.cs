using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;

namespace Panda
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string productID = Request.QueryString["id"];
                string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    using (SqlCommand command = new SqlCommand("SELECT * FROM Products WHERE ProductID = @ProductID", connection))
                    {
                        command.Parameters.AddWithValue("@ProductID", productID);
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            ProductRepeater.DataSource = reader;
                            ProductRepeater.DataBind();
                        }
                    }
                }
            }

        }

        protected void AddToCartButton_Click(object sender, EventArgs e)
        {
            if (Session["FirstName"] != null) // Check if the user is logged in
            {
                string productID = Request.QueryString["id"];
                string connectionString = ConfigurationManager.ConnectionStrings["CS_PandaDB"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    using (SqlCommand command = new SqlCommand("SELECT * FROM Products WHERE ProductID = @ProductID", connection))
                    {
                        command.Parameters.AddWithValue("@ProductID", productID);
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                Product product = new Product
                                {
                                    ProductID = reader["ProductID"].ToString(),
                                    ProductName = reader["ProductName"].ToString(),
                                    ProductDescription = reader["ProductDescription"].ToString(),
                                    PhotoPath = reader["PhotoPath"].ToString(),
                                    ProductPrice = decimal.Parse(reader["ProductPrice"].ToString()),
                                    Quantity = int.Parse(QuantityDropDownList.SelectedValue)
                                };

                                if (Session["Cart"] == null)
                                {
                                    List<Product> cart = new List<Product>();
                                    cart.Add(product);
                                    Session["Cart"] = cart;
                                }
                                else
                                {
                                    List<Product> cart = (List<Product>)Session["Cart"];
                                    cart.Add(product);
                                    Session["Cart"] = cart;
                                }
                            }
                        }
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