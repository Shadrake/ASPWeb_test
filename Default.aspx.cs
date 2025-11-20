using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services.Description;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPWeb
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ListBoxDias.Items.Add("Lunes");
                ListBoxDias.Items.Add("Martes");
                ListBoxDias.Items.Add("Miércoles");
                ListBoxDias.Items.Add("Jueves");
                ListBoxDias.Items.Add("Viernes");
                ListBoxDias.Items.Add("Sábado");
                ListBoxDias.Items.Add("Domingo");
            }
        }

        protected void btnNombre_Click(object sender, EventArgs e)
        {
           btnNombre.Text = TxtName.Text;
        }

        protected void btnMostrarLista_Click(object sender, EventArgs e)
        {
            if (ListBoxDias.SelectedItem != null)
            {
                txtMostrar.Value = ListBoxDias.SelectedItem.Text;
            }
            else
            {
                txtMostrar.Value = "No has seleccionado ningún día.";
            }
        }

        protected void ListBoxDias_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ListBoxDias.SelectedItem != null)
            {
                txtMostrar.Value = ListBoxDias.SelectedItem.Text;
            }
            else
            {
                txtMostrar.Value = "No has seleccionado ningún día.";
            }
        }
    }
}