using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Sistema.Gestion.Entidad;
using Sistema.Gestion.Negocios;

namespace Sistema.Gestion.Presentacion
{
    public partial class CrudAulas : System.Web.UI.Page
    {
        AulasN aulasn = new AulasN();
        AulasE aulase = new AulasE();
        void mostrar()
        {
            GridView1.DataSource = aulasn.mostrarAulas();
            GridView1.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) { return; }
            mostrar();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Insertar")
            {
                //txtId,txtApe,txtNom,txtTitulo
                TextBox txtNom = (TextBox)GridView1.FooterRow.FindControl("txtNombreAula");
                TextBox txtCap = (TextBox)GridView1.FooterRow.FindControl("txtCapacidad");
                aulase.nombre_aula = txtNom.Text;
                aulase.capacidad = int.Parse(txtCap.Text);
                aulasn.insertarAula(aulase);
                GridView1.EditIndex = -1;
                mostrar();
            }
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            mostrar();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            mostrar();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int n = e.RowIndex;
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdAula");
            TextBox txtNom = (TextBox)GridView1.Rows[n].FindControl("txtNombreAula");
            TextBox txtCap = (TextBox)GridView1.Rows[n].FindControl("txtCapacidad");

            aulase.id_aula = int.Parse(txtId.Text);
            aulase.nombre_aula = txtNom.Text;
            aulase.capacidad = int.Parse(txtCap.Text);
            aulasn.actualizarAula(aulase);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            aulase.id_aula = xcod;
            aulasn.eliminarAula(aulase);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }
    }
    
}