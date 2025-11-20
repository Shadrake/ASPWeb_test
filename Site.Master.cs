using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ASPWeb
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null)
            {
                lblUsuarioMaster.InnerText = "Hola, " + Session["Usuario"].ToString();
            }
            else
            {
                lblUsuarioMaster.InnerText = "Invitado";
            }
        }
    }
}