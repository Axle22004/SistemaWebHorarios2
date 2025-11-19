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
    public partial class CrudHorarios : System.Web.UI.Page
    {
        HorariosN horariosn = new HorariosN();
        HorariosE horariose = new HorariosE();
        void mostrar()
        {
            GridView1.DataSource = horariosn.mostrarHorarios();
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
                TextBox txtIdC = (TextBox)GridView1.FooterRow.FindControl("txtIdCurso");
                TextBox txtIdA = (TextBox)GridView1.FooterRow.FindControl("txtIdAula");
                TextBox txtIdPe = (TextBox)GridView1.FooterRow.FindControl("txtIdPeriodo");
                TextBox txtDia = (TextBox)GridView1.FooterRow.FindControl("txtDiaSem");
                TextBox txtHi = (TextBox)GridView1.FooterRow.FindControl("txtHoraInicio");
                TextBox txtHf = (TextBox)GridView1.FooterRow.FindControl("txtHoraFin");

                horariose.id_profesor = int.Parse(txtIdPr.Text);
                horariose.id_curso = int.Parse(txtIdC.Text);
                horariose.id_aula = int.Parse(txtIdA.Text);
                horariose.id_periodo = int.Parse(txtIdPe.Text);
                horariose.dia_semana = txtDia.Text;
                horariose.hora_inicio= txtHi.Text;
                horariose.hora_fin = txtHf.Text;
                horariosn.insertarHorario(horariose);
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
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdHorario");
            TextBox txtIdPr = (TextBox)GridView1.Rows[n].FindControl("txtIdProfesor");
            TextBox txtIdC = (TextBox)GridView1.Rows[n].FindControl("txtIdCurso");
            TextBox txtIdA = (TextBox)GridView1.Rows[n].FindControl("txtIdAula");
            TextBox txtIdPe = (TextBox)GridView1.Rows[n].FindControl("txtIdPeriodo");
            TextBox txtDia = (TextBox)GridView1.Rows[n].FindControl("txtDiaSem");
            TextBox txtHi = (TextBox)GridView1.Rows[n].FindControl("txtHoraInicio");
            TextBox txtHf = (TextBox)GridView1.Rows[n].FindControl("txtHoraFin");

            horariose.id_horario = int.Parse(txtId.Text);
            horariose.id_profesor = int.Parse(txtIdPr.Text);
            horariose.id_curso = int.Parse(txtIdC.Text);
            horariose.id_aula = int.Parse(txtIdA.Text);
            horariose.id_periodo = int.Parse(txtIdPe.Text);
            horariose.dia_semana = txtDia.Text;
            horariose.hora_inicio = txtHi.Text;
            horariose.hora_fin = txtHf.Text;
            horariosn.actualizarHorario(horariose);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            horariose.id_horario = xcod;
            horariosn.eliminarHorario(horariose);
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
