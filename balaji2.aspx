<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="balaji2.aspx.cs"
    MasterPageFile="~/Site.Master"
    Inherits="testfolder.balaji2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Balaji Page 2</title>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h1>This is Balaji Page 2</h1>

    <br />

    <asp:Button ID="btnClick"
        runat="server"
        Text="Click Me"
        OnClick="btnClick_Click" />

    <br /><br />

    <asp:Label ID="lblMessage"
        runat="server"
        ForeColor="Green"
        Font-Size="Large">
    </asp:Label>

    <hr />

    <h3>Enter Your Name</h3>

    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

    <asp:Button ID="btnSubmit"
        runat="server"
        Text="Submit"
        OnClick="btnSubmit_Click" />

    <br /><br />

    <asp:Label ID="lblResult"
        runat="server"
        ForeColor="Blue">
    </asp:Label>



<h3>Terms and Conditions</h3>

<asp:CheckBox ID="chkAgree"
    runat="server"
    Text="I Agree to Terms and Conditions" />

<br/><br/>

<asp:Button ID="btnCheck"
    runat="server"
    Text="Submit"
    OnClick="btnCheck_Click" />

<br/><br/>

<asp:Label ID="lblCheckResult"
    runat="server"
    ForeColor="Green">
</asp:Label></asp:Content>