using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Sistema.Gestion.Entidad;
using Sistema.Gestion.Negocios;


namespace Sistema.Gestion.Presentacion
{
    public partial class CrudPeriodos : System.Web.UI.Page
    {
        PeriodosN periodosn = new PeriodosN();
        PeriodosE periodose = new PeriodosE();
        
        void mostrar()
        {
            GridView1.DataSource = periodosn.mostrarPeriodos();
            GridView1.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) { return; }

            if (!IsPostBack)
            {
                mostrar();
                mostrarTarjetas(); 
            }
            mostrar();

           
        }



        void mostrarTarjetas()
        {
            DataSet ds = periodosn.mostrarPeriodos();
            RepeaterPeriodos.DataSource = ds;
            RepeaterPeriodos.DataBind();
        }



        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Insertar")
            {
                Label lblMensaje = (Label)FindControl("lblMensaje");

                TextBox txtNom = (TextBox)GridView1.FooterRow.FindControl("txtNombrePeriodo");
                TextBox txtFi = (TextBox)GridView1.FooterRow.FindControl("txtFechaInicio");
                TextBox txtFf = (TextBox)GridView1.FooterRow.FindControl("txtFechaFin");
                TextBox txtEst = (TextBox)GridView1.FooterRow.FindControl("txtEstado");

                string nombre = txtNom.Text.Trim();
                string fechaIni = txtFi.Text.Trim();
                string fechaFin = txtFf.Text.Trim();
                string estado = txtEst.Text.Trim();

               
               
                if (nombre == "" || fechaIni == "" || fechaFin == "" || estado == "")
                {
                    lblMensaje.Text = "✘ Todos los campos son obligatorios.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return; 
                }

              
                DateTime fi, ff;

                if (!DateTime.TryParse(fechaIni, out fi) || !DateTime.TryParse(fechaFin, out ff))
                {
                    lblMensaje.Text = "✘ Formato de fecha inválido.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return; 
                }

                
                if (fi >= ff)
                {
                    lblMensaje.Text = "✘ La fecha de inicio debe ser menor a la fecha final.";
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return;
                }

               
                if (PeriodoExiste(nombre))
                {
                    lblMensaje.Text = "✘ Ya existe el periodo " + nombre;
                    lblMensaje.ForeColor = System.Drawing.Color.Red;
                    return;
                }

              
                periodose.nombre_periodo = nombre;
                periodose.fecha_inicio = fechaIni;
                periodose.fecha_fin = fechaFin;
                periodose.estado = estado;

               
                periodosn.insertarPeriodo(periodose);

                lblMensaje.Text = "✔ Periodo registrado con éxito.";
                lblMensaje.ForeColor = System.Drawing.Color.Green;

                GridView1.EditIndex = -1;
                mostrar();

                return;



                ClientScript.RegisterStartupScript(
            this.GetType(),
            "toastInsert",
            "mostrarToast('Periodo insertado correctamente', 'exito');",
            true
        );


            }







        }


        private bool PeriodoExiste(string nombre)
        {
            DataTable dt = periodosn.mostrarPeriodos().Tables[0];

            foreach (DataRow row in dt.Rows)
            {
                if (row["nombre_periodo"].ToString().Trim().Equals(nombre, StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }

            return false;
        }
        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            periodose.id_periodo = xcod;
            periodosn.eliminarPeriodo(periodose);
            GridView1.EditIndex = -1;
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
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdPeriodo");
            TextBox txtNom = (TextBox)GridView1.Rows[n].FindControl("txtNombrePeriodo");
            TextBox txtFi = (TextBox)GridView1.Rows[n].FindControl("txtFechaInicio");
            TextBox txtFf = (TextBox)GridView1.Rows[n].FindControl("txtFechaFin");
            TextBox txtEst = (TextBox)GridView1.Rows[n].FindControl("txtEstado");

            periodose.id_periodo = int.Parse(txtId.Text);
            periodose.nombre_periodo = txtNom.Text;
            periodose.fecha_inicio = txtFi.Text;
            periodose.fecha_fin = txtFf.Text;
            periodose.estado = txtEst.Text;
            periodosn.actualizarPeriodo(periodose);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                
                DateTime fi = DateTime.Parse(DataBinder.Eval(e.Row.DataItem, "fecha_inicio").ToString());
                DateTime ff = DateTime.Parse(DataBinder.Eval(e.Row.DataItem, "fecha_fin").ToString());
                DateTime hoy = DateTime.Now.Date;

                
                int diasTotales = (ff - fi).Days;
                int diasTranscurridos = (hoy - fi).Days;
                int diasFaltantes = (ff - hoy).Days;

                if (diasTranscurridos < 0) diasTranscurridos = 0;
                if (diasFaltantes < 0) diasFaltantes = 0;

                double porcentaje = (diasTotales > 0)
                    ? (double)diasTranscurridos / diasTotales * 100
                    : 0;

                if (porcentaje < 0) porcentaje = 0;
                if (porcentaje > 100) porcentaje = 100;

                
                Label lblT = e.Row.FindControl("lblDiasTotales") as Label;
                Label lblTr = e.Row.FindControl("lblTranscurridos") as Label;
                Label lblF = e.Row.FindControl("lblFaltantes") as Label;
                Label lblP = e.Row.FindControl("lblPorcentaje") as Label;
                Label lblE = e.Row.FindControl("lblEstadoCalc") as Label;
                var bar = e.Row.FindControl("barProgress") as System.Web.UI.HtmlControls.HtmlGenericControl;

                lblT.Text = diasTotales.ToString();
                lblTr.Text = diasTranscurridos.ToString();
                lblF.Text = diasFaltantes.ToString();
                lblP.Text = Math.Round(porcentaje) + "%";

                
                bar.Style["width"] = Math.Round(porcentaje) + "%";

                
                if (hoy < fi)
                {
                    lblE.Text = "Pendiente";
                    lblE.ForeColor = System.Drawing.Color.RoyalBlue;
                }
                else if (hoy > ff)
                {
                    lblE.Text = "Finalizado";
                    lblE.ForeColor = System.Drawing.Color.Maroon;
                }
                else
                {
                    lblE.Text = "En curso";
                    lblE.ForeColor = System.Drawing.Color.Green;
                }
            }
        }





    }
}