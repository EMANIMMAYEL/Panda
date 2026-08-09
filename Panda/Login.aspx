<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Panda.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6 mt-5 mb-5">
                <h2 class="text-center">Login</h2>
                <div class="form-group mb-3">
                    <asp:TextBox ID="loginEmail" runat="server" CssClass="form-control" placeholder="Your Email Address"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="loginEmail" ErrorMessage="Email address is required" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                    <asp:RegularExpressionValidator ControlToValidate="loginEmail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" ErrorMessage="Invalid email address" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                </div>
                <div class="form-group mb-3">
                    <asp:TextBox ID="loginPassword" runat="server" CssClass="form-control" placeholder="Your Password" TextMode="Password"></asp:TextBox>
                    <asp:RequiredFieldValidator ControlToValidate="loginPassword" ErrorMessage="Password is required" runat="server" ForeColor="#ee3250" Display="Dynamic" />
                </div>
                <asp:Panel ID="loginError" runat="server" CssClass="alert alert-danger" Visible="false">
                    Invalid email or password.
                </asp:Panel>
                <div class="form-group mb-3">
                    <asp:Button ID="loginButton" Text="Login" OnClick="loginButton_Click" runat="server" CssClass="btn btn-login btn-block" />
                </div>
                <div class="form-group">
                    <asp:LinkButton Text="Create Account" ID="createAccountLink" PostBackUrl="~/Register.aspx" runat="server" CssClass="btn btn-create btn-block" CausesValidation="false" />
                </div>
            </div>
        </div>
    </div>

</asp:Content>
