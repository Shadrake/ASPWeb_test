using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPWeb
{
    public partial class LogIn : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null)
            {
                lblStatus.InnerText = "Usuario conectado: " + Session["Usuario"].ToString();
            }
            else
            {
                lblStatus.InnerText = "Estado de sesión: Desconectado";
            }
        }
        protected void btnLogIn_Click(object sender, EventArgs e)
        {
            string usuario = txtUsername.Value.Trim();
            string contrasena = txtPassword.Value.Trim();

            if (string.IsNullOrEmpty(usuario) || string.IsNullOrEmpty(contrasena))
            {
                lblStatus.InnerText = "Debes ingresar usuario y contraseña.";
                return;
            }

            else if (usuario == "admin" && contrasena == "pass1234")
            {
                lblStatus.InnerText = $"Usuario '{usuario}' ha iniciado sesión.";
            }

            else
            {
                lblStatus.InnerText = "Usuario o contraseña incorrectos.";
            }
        }
    }
}