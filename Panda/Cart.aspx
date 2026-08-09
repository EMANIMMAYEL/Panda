<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="Panda.Cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5">
        <table class="table table-striped">
            <thead>
                <tr>
                    <th scope="col">Product Image</th>
                    <th scope="col">Product Name</th>
                    <th scope="col">Description</th>
                    <th scope="col">Price</th>
                    <th scope="col">Quantity</th>
                    <th scope="col">Total</th>
                </tr>
            </thead>
            <asp:Repeater ID="CartRepeater" runat="server">
                <ItemTemplate>
                    <tr>
                        <td>
                            <img src='<%# Eval("PhotoPath") %>' class="img-fluid" style="width: 50px; height: 50px;" alt="Product Image"></td>
                        <td><%#Eval("ProductName") %></td>
                        <td><%#Eval("ProductDescription") %></td>
                        <td><%# Eval("ProductPrice") %> ريال</td>
                        <td><%# Eval("Quantity") %></td>
                        <td><%# Eval("ProductPrice", "{0:N2}") %> x <%# Eval("Quantity") %> = <%# (Convert.ToDecimal(Eval("ProductPrice")) * Convert.ToInt32(Eval("Quantity"))).ToString("N2") %> ريال</td>
                    </tr>
                </ItemTemplate>
            </asp:Repeater>
        </table>
        <div class="row mt-5">
            <div class="col-md-6 offset-md-6">
                <h4 class="text-dark"><strong>Total: <%# GetTotal() %> ريال</strong></h4>
                <asp:Button ID="PlaceOrderButton" Text="Place Order" OnClick="PlaceOrderButton_Click" runat="server" CssClass="btn btn-login btn-block" />
            </div>
        </div>
    </div>


</asp:Content>
