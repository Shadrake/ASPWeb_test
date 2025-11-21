<%@ Page Title="Log In" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="LogIn.aspx.cs" Inherits="ASPWeb.LogIn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h1 id="aspnetTitle"> <%=Session["Usuario"] != null ? $"El usuario es '{Session["Usuario"]}" : "" %></h1>

    <h2>INICIA SESIÓN</h2>

    <p>Nombre de usuario:
        <input id="txtUsername" type="text" runat="server" />
    </p>

    <p>Contraseña:
        <input id="txtPassword" type="password" runat="server" />
    </p>

    <p>
        <asp:Button ID="btnLogIn" runat="server" 
                    BackColor="#99CCFF"
                    OnClick="btnLogIn_Click"
                    Text="Iniciar Sesión" />
    </p>

    <p id="lblStatus" runat="server">
        Estado de sesión: Desconectado
    </p>

</asp:Content>
