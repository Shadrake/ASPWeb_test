<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LogIn.aspx.cs" Inherits="ASPWeb.LogIn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">


p {
  margin-top: 0;
  margin-bottom: 1rem;
}

*,
*::before,
*::after {
  box-sizing: border-box;
}

input,
select,
textarea {
    max-width: 280px;
    width: 237px;
}

input,
button,
select,
optgroup,
textarea {
  margin: 0;
  font-family: inherit;
  font-size: inherit;
  line-height: inherit;
}

button,
[type=button],
[type=reset],
[type=submit] {
  -webkit-appearance: button;
}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p id="lblLogIn">INICIA SESIÓN</p>
            <p id="LblUsername">Nombre de usuario: <input id="txtUsername" type="text" runat="server" /></p>
            <p id="lblPassword">Contraseña:
                <input id="txtPassword" type="text" runat="server"/></p>
            <p>
                <asp:Button ID="btnLogIn" runat="server" BackColor="#99CCFF" OnClick="btnLogIn_Click" Text="Iniciar Sesión" />
            </p>
            <p id="lblStatus" runat="server">
                Estado de sersión: Desconectado </p>
        </div>
    </form>
</body>
</html>
