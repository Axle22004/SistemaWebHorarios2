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
    public partial class CrudCursos : System.Web.UI.Page
    {
        CursosN cursosn = new CursosN();
        CursosE cursose = new CursosE();
        void mostrar()
        {
            GridView1.DataSource = cursosn.mostrarCursos();
            GridView1.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) { return; }

            if (!IsPostBack)
            {
                cargarEstadisticas();
                cargarModalidades();

            }

            mostrar();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Insertar")
            {
                //txtId,txtApe,txtNom,txtTitulo
                TextBox txtNom = (TextBox)GridView1.FooterRow.FindControl("txtNombreCurso");
                TextBox txtCod = (TextBox)GridView1.FooterRow.FindControl("txtCodCurso");
                TextBox txtSec = (TextBox)GridView1.FooterRow.FindControl("txtSeccion");
                TextBox txtMod = (TextBox)GridView1.FooterRow.FindControl("txtModalidad");

                cursose.nombre_curso = txtNom.Text;
                cursose.codigo_curso = txtCod.Text;
                cursose.seccion = txtSec.Text;
                cursose.modalidad = txtMod.Text;
                cursosn.insertarCurso(cursose);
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
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdCurso");
            TextBox txtNom = (TextBox)GridView1.Rows[n].FindControl("txtNombreCurso");
            TextBox txtCod = (TextBox)GridView1.Rows[n].FindControl("txtCodCurso");
            TextBox txtSec = (TextBox)GridView1.Rows[n].FindControl("txtSeccion");
            TextBox txtMod = (TextBox)GridView1.Rows[n].FindControl("txtModalidad");

            cursose.id_curso = int.Parse(txtId.Text);
            cursose.nombre_curso = txtNom.Text;
            cursose.codigo_curso = txtCod.Text;
            cursose.seccion = txtSec.Text;
            cursose.modalidad = txtMod.Text;
            cursosn.actualizarCurso(cursose);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            cursose.id_curso = xcod;
            cursosn.eliminarCurso(cursose);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }
        void cargarEstadisticas()
        {
            CursosN cursoN = new CursosN();

            lblTotalCursos.Text = cursoN.ObtenerTotalCursos().ToString();
            lblTotalSecciones.Text = cursoN.ObtenerTotalSecciones().ToString();

        }



        void cargarModalidades()
        {
            CursosN cursoN = new CursosN();
            gvModalidades.DataSource = cursoN.ObtenerModalidades();
            gvModalidades.DataBind();
        }
    }
}