<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ProductDetails.aspx.cs" Inherits="Panda.ProductDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5">
        <div class="row">
            <asp:Repeater ID="ProductRepeater" runat="server">
                <ItemTemplate>
                    <!-- Left Side: Product Image -->
                    <div class="col-md-6">
                        <img src='<%# Eval("PhotoPath") %>' class="img-fluid" alt="Product Image">
                    </div>

                    <!-- Right Side: Product Details -->
                    <div class="col-md-6">
                        <h2 class="font-weight-bold"><%#Eval("ProductName") %></h2>
                        <p class="mt-3"><%#Eval("ProductDescription") %></p>
                        <h4 class="text-dark"><strong><%# Eval("ProductPrice") %> ريال</strong></h4>
                </ItemTemplate>
            </asp:Repeater>
            <div class="mt-4 d-flex align-items-center">
                <label for="quantity" class="me-2">Quantity:</label>
                <div class="input-group">
                    <asp:DropDownList ID="QuantityDropDownList" runat="server" CssClass="form-select">
                        <asp:ListItem>1</asp:ListItem>
                        <asp:ListItem>2</asp:ListItem>
                        <asp:ListItem>3</asp:ListItem>
                        <asp:ListItem>4</asp:ListItem>
                        <asp:ListItem>5</asp:ListItem>
                    </asp:DropDownList>

                </div>
                <asp:Button ID="AddToCartButton" Text="Add to Cart" OnClick="AddToCartButton_Click" CommandArgument='<%# ((TextBox)Container.FindControl("QuantityTextBox")).Text %>' runat="server" CssClass="btn btn-login btn-block ms-3" />
            </div>
        </div>

    </div>



</asp:Content>
