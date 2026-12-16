<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="form2.aspx.cs"
    Inherits="testfolder.form2"
    MasterPageFile="~/Site.Master"
    Title="Registration Form" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

<style>
    body {
        font-family: Arial;
        background: #e8f0fe;
    }

    .box {
        width: 350px;
        margin: 40px auto;
        padding: 25px;
        background: white;
        border-radius: 10px;
        box-shadow: 0 0 10px gray;
    }

    h2 {
        text-align: center;
        color: blue;
    }

    .input {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        box-sizing: border-box;
    }

    .btn {
        padding: 10px 20px;
        background: blue;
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

<div class="box">

    <h2>Registration Form</h2>

    Full Name:
    <asp:TextBox ID="txtName" runat="server" CssClass="input" />

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtName"
        ErrorMessage="Name required"
        CssClass="error" Display="Dynamic" />

    <br />

    Email:
    <asp:TextBox ID="txtEmail" runat="server"
        CssClass="input" TextMode="Email" />

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtEmail"
        ErrorMessage="Email required"
        CssClass="error" Display="Dynamic" />

    <asp:RegularExpressionValidator runat="server"
        ControlToValidate="txtEmail"
        ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
        ErrorMessage="Invalid email"
        CssClass="error" Display="Dynamic" />

    <br />

    Mobile Number:
    <asp:TextBox ID="txtMobile" runat="server"
        CssClass="input" MaxLength="10" />

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtMobile"
        ErrorMessage="Mobile required"
        CssClass="error" Display="Dynamic" />

    <asp:RegularExpressionValidator runat="server"
        ControlToValidate="txtMobile"
        ValidationExpression="^[6-9][0-9]{9}$"
        ErrorMessage="Enter valid 10-digit mobile"
        CssClass="error" Display="Dynamic" />

    <br />

    Password:
    <asp:TextBox ID="txtPassword" runat="server"
        CssClass="input" TextMode="Password" />

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtPassword"
        ErrorMessage="Password required"
        CssClass="error" Display="Dynamic" />

    <asp:RegularExpressionValidator runat="server"
        ControlToValidate="txtPassword"
        ValidationExpression="^.{5,20}$"
        ErrorMessage="Password must be 5-20 characters"
        CssClass="error" Display="Dynamic" />

    <br />

    Confirm Password:
    <asp:TextBox ID="txtConfirm" runat="server"
        CssClass="input" TextMode="Password" />

    <asp:CompareValidator runat="server"
        ControlToValidate="txtConfirm"
        ControlToCompare="txtPassword"
        ErrorMessage="Password does not match"
        CssClass="error" Display="Dynamic" />

    <asp:RequiredFieldValidator runat="server"
        ControlToValidate="txtConfirm"
        ErrorMessage="Confirm password required"
        CssClass="error" Display="Dynamic" />

    <br /><br />

    <asp:Button ID="btnRegister" runat="server"
        Text="Register" CssClass="btn"
        OnClick="btnRegister_Click" />

    <asp:Button ID="btnReset" runat="server"
        Text="Reset" CssClass="btn"
        CausesValidation="false"
        OnClick="btnReset_Click" />

    <br /><br />

    <asp:ValidationSummary runat="server" ForeColor="Red" />

    <asp:Label ID="lblMessage" runat="server" />

</div>

</asp:Content>