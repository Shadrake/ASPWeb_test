<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ASPWeb._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <section class="row" aria-labelledby="aspnetTitle">
            <h1 id="aspnetTitle"> <%=Session["Usuario"] != null ? $"El usuario es '{Session["Usuario"]}" : "" %></h1>
            <p class="lead">ASP.NET is a free web framework for building great Web sites and Web applications using HTML, CSS, and JavaScript.</p>
            <p><a href="http://www.asp.net" class="btn btn-primary btn-md">
                <asp:Button ID="btnLearnMore" runat="server" BackColor="#6699FF" Text="Learn More" />
                </a></p>
            <hr />
            <hr />
            <p>- Escribe en la casilla y pulsa el siguiente botón para cambiar el nombre de este:</p>
            <p>
                <asp:TextBox ID="TxtName" runat="server" Width="157px">Nombre aquí</asp:TextBox>
                <asp:Button ID="btnNombre" runat="server" BackColor="#99CCFF" OnClick="btnNombre_Click" Text="¡Púlsame!" />
            </p>
            <hr />
            - Selecciona un día de la semana para mostrarlo en el recuadro de abajo.<br />
            <p>
                <asp:ListBox ID="ListBoxDias" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ListBoxDias_SelectedIndexChanged" Width="196px">
                    <asp:ListItem>Lunes</asp:ListItem>
                    <asp:ListItem>Martes</asp:ListItem>
                    <asp:ListItem Value="Miercoles">Miércoles</asp:ListItem>
                    <asp:ListItem>Jueves</asp:ListItem>
                    <asp:ListItem>Viernes</asp:ListItem>
                    <asp:ListItem>Sabado</asp:ListItem>
                    <asp:ListItem>Domingo</asp:ListItem>
                </asp:ListBox>
            </p>
            <p>
                <input id="txtMostrar" type="text" runat="server" /></p>
        </section>

    </main>

</asp:Content>
