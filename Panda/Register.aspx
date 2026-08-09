<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Panda.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 mt-5 mb-5">
                <h2>CREATE ACCOUNT</h2>
                <p>Please register below to create an account</p>
                <div class="row">
                    <div class="col-md-6 form-group">
                        <asp:TextBox ID="fname" runat="server" CssClass="form-control" placeholder="Enter your first name"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="fname" ErrorMessage="First name is required" runat="server" ForeColor="#ee3250" />
                    </div>
                    <div class="col-md-6 form-group">
                        <asp:TextBox ID="lname" runat="server" CssClass="form-control" placeholder="Enter your last name"></asp:TextBox>
                        <asp:RequiredFieldValidator ControlToValidate="lname" ErrorMessage="Last name is required" runat="server" ForeColor="#ee3250" />
                    </div>
                </div>
                <div class="form-group mb-3">
                    <asp:TextBox ID="email" runat="server" CssClass="form-control" placeholder="Your Email Address"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="email" ErrorMessage="Email address is required" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                    <asp:RegularExpressionValidator ControlToValidate="email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email address" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                </div>
                <div class="form-group mb-3">
                    <asp:TextBox ID="yourpassword" runat="server" CssClass="form-control" placeholder="Your Password" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="yourpassword" ErrorMessage="Password is required" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                    <asp:RegularExpressionValidator ControlToValidate="yourpassword" ValidationExpression=".{8,}" ErrorMessage="Password must be at least 8 characters" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                </div>
                <asp:Panel ID="exists" runat="server" CssClass="alert alert-danger" Visible="false">
                    User already exists in the database.
                </asp:Panel>

                <asp:Panel ID="newUser" runat="server" CssClass="alert alert-success" Visible="false">
                    User added successfully to the database.
                </asp:Panel>
                <div class="form-group mb-3">
                    <asp:Button ID="registerButton" Text="Create An Account" OnClick="registerButton_Click" runat="server" CssClass="btn btn-login btn-block" />
                </div>
                <div class="form-group">
                    <asp:LinkButton Text="Sign In" ID="login" PostBackUrl="~/Login.aspx" runat="server" CssClass="btn btn-create btn-block" CausesValidation="false" />

                </div>
            </div>
        </div>
    </div>

</asp:Content>
