
<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="form.aspx.cs"
    Inherits="testfolder.form"
    MasterPageFile="~/Site.Master"
    Title="Login Page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: Arial;
            background: #667eea;
        }

        .login {
            width: 320px;
            background: white;
            padding: 30px;
            margin: 60px auto;
            border-radius: 12px;
            box-shadow: 0 5px 20px #444;
        }

        h2 { text-align: center; }

        .input {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            box-sizing: border-box;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #667eea;
            color: white;
            border: none;
            cursor: pointer;
        }

        .error {
            color: red;
            font-size: 12px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<div class="login">

    <h2>Login Form</h2>

    Username:
    <asp:TextBox ID="txtUsername" runat="server"
        CssClass="input" />

    <asp:RequiredFieldValidator
        ID="rfvUsername" runat="server"
        ControlToValidate="txtUsername"
        ErrorMessage="Username is required"
        CssClass="error" Display="Dynamic" />

    <asp:RegularExpressionValidator
        ID="revUsername" runat="server"
        ControlToValidate="txtUsername"
        ValidationExpression="^[a-zA-Z0-9_]{3,20}$"
        ErrorMessage="Enter 3-20 letters, numbers or _"
        CssClass="error" Display="Dynamic" />

    <br />

    Password:
    <asp:TextBox ID="txtPassword" runat="server"
        TextMode="Password" CssClass="input" />

    <asp:RequiredFieldValidator
        ID="rfvPassword" runat="server"
        ControlToValidate="txtPassword"
        ErrorMessage="Password is required"
        CssClass="error" Display="Dynamic" />

    <asp:RegularExpressionValidator
        ID="revPassword" runat="server"
        ControlToValidate="txtPassword"
        ValidationExpression="^.{5,20}$"
        ErrorMessage="Password must be 5-20 characters"
        CssClass="error" Display="Dynamic" />

    <br /><br />

    <asp:CheckBox ID="chkRemember" runat="server"
        Text="Remember Me" />

    <br /><br />

    <asp:Button ID="btnLogin" runat="server"
        Text="LOGIN" CssClass="btn"
        OnClick="btnLogin_Click" />

    <br /><br />

    <asp:ValidationSummary ID="ValidationSummary1"
        runat="server" ForeColor="Red" />

    <asp:Label ID="lblMessage" runat="server" />

</div>

</asp:Content>
