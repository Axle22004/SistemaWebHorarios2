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
    public partial class CrudAsistencia : System.Web.UI.Page
    {
        AsistenciaN asistencian = new AsistenciaN();
        AsistenciaE asistenciae = new AsistenciaE();
        void mostrar()
        {
            GridView1.DataSource = asistencian.mostrarAsistencia();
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
                TextBox txtIdPr = (TextBox)GridView1.FooterRow.FindControl("txtIdProfesor");
                TextBox txtFec = (TextBox)GridView1.FooterRow.FindControl("txtFecha");
                TextBox txtEst = (TextBox)GridView1.FooterRow.FindControl("txtEstado");
                TextBox txtObs = (TextBox)GridView1.FooterRow.FindControl("txtObs");

                asistenciae.id_profesor = int.Parse(txtIdPr.Text);
                asistenciae.fecha = txtFec.Text;
                asistenciae.estado = txtEst.Text;
                asistenciae.observacion = txtObs.Text;
                asistencian.insertarAsistencia(asistenciae);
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
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdAsistencia");
            TextBox txtIdPr = (TextBox)GridView1.Rows[n].FindControl("txtIdProfesor");
            TextBox txtFec = (TextBox)GridView1.Rows[n].FindControl("txtFecha");
            TextBox txtEst = (TextBox)GridView1.Rows[n].FindControl("txtEstado");
            TextBox txtObs = (TextBox)GridView1.Rows[n].FindControl("txtObs");

            asistenciae.id_asistencia = int.Parse(txtId.Text);
            asistenciae.id_profesor = int.Parse(txtIdPr.Text);
            asistenciae.fecha = txtFec.Text;
            asistenciae.estado = txtEst.Text;
            asistenciae.observacion = txtObs.Text;
            asistencian.actualizarAsistencia(asistenciae);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            asistenciae.id_asistencia = xcod;
            asistencian.eliminarAsistencia(asistenciae);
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