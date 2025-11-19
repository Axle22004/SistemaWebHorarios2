using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;

namespace Sistema.Gestion.Presentacion
{
    public partial class sesion : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            if (FormsAuthentication.Authenticate(txtUsu.Text, txtCon.Text))
            {
                FormsAuthentication.RedirectFromLoginPage(txtUsu.Text, false);
            }
            else
            {
                Response.Write("Usuario no reconocido");
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            txtUsu.Text = "";
            txtCon.Text = "";
        }
    }
}