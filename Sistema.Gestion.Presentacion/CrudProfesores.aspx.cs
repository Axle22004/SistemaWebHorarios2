using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Sistema.Gestion.Entidad;
using Sistema.Gestion.Negocios;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.IO;

namespace Sistema.Gestion.Presentacion
{
    public partial class CrudProfesores : System.Web.UI.Page
    {
        ProfesoresN profesorn = new ProfesoresN();
        ProfesoresE profesore = new ProfesoresE();
        void mostrar()
        {
            GridView1.DataSource = profesorn.mostrarprofesores();
            GridView1.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
          
                if (Page.IsPostBack) { return; }
            if (!IsPostBack)
            {
                cargarTarjetas();
            }
            mostrar();
        }
        private void cargarTarjetas()
        {
            lblTotalProfesores.Text = profesorn.contarProfesores().ToString();
            lblEspecialidades.Text = profesorn.contarEspecialidades().ToString();

        }
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Insertar")
            {
                //txtId,txtApe,txtNom,txtTitulo
                TextBox txtNom = (TextBox)GridView1.FooterRow.FindControl("txtNombre");
                TextBox txtEsp = (TextBox)GridView1.FooterRow.FindControl("txtEspecialidad");
                TextBox txtCor = (TextBox)GridView1.FooterRow.FindControl("txtCorreo");
                TextBox txtTel = (TextBox)GridView1.FooterRow.FindControl("txtTelefono");
                profesore.nombre_completo = txtNom.Text;
                profesore.especialidad = txtEsp.Text;
                profesore.correo = txtCor.Text;
                profesore.telefono = txtTel.Text;
                profesorn.insertarprofesor(profesore);
                GridView1.EditIndex = -1;
                mostrar();
            }

            if (e.CommandName == "FichaProfesor")
            {
                int id = Convert.ToInt32(e.CommandArgument);


                ProfesoresN profesorn = new ProfesoresN();
                DataTable dt = profesorn.buscarProfesorPorId(id).Tables[0];

                if (dt.Rows.Count > 0)
                {
                    string nombre = dt.Rows[0]["nombre_completo"].ToString();
                    string especialidad = dt.Rows[0]["especialidad"].ToString();
                    string correo = dt.Rows[0]["correo"].ToString();
                    string telefono = dt.Rows[0]["telefono"].ToString();


                    ScriptManager.RegisterStartupScript(this, this.GetType(), "mostrarFicha",
                        $"mostrarFicha('{nombre}', '{especialidad}', '{correo}', '{telefono}');", true);
                }
            }

            if (e.CommandName == "FichaProfesor")
            {
                int id = Convert.ToInt32(e.CommandArgument);


                ViewState["idProfesorFicha"] = id;

                ProfesoresN profesorn = new ProfesoresN();
                DataTable dt = profesorn.buscarProfesorPorId(id).Tables[0];

                if (dt.Rows.Count > 0)
                {
                    string nombre = dt.Rows[0]["nombre_completo"].ToString();
                    string especialidad = dt.Rows[0]["especialidad"].ToString();
                    string correo = dt.Rows[0]["correo"].ToString();
                    string telefono = dt.Rows[0]["telefono"].ToString();

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "mostrarFicha",
                        $"mostrarFicha('{nombre}', '{especialidad}', '{correo}', '{telefono}');", true);
                }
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
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtIdProfesor");
            TextBox txtNom = (TextBox)GridView1.Rows[n].FindControl("txtNombre");
            TextBox txtEsp = (TextBox)GridView1.Rows[n].FindControl("txtEspecialidad");
            TextBox txtCor = (TextBox)GridView1.Rows[n].FindControl("txtCorreo");
            TextBox txtTel = (TextBox)GridView1.Rows[n].FindControl("txtTelefono");

            profesore.id_profesor = int.Parse(txtId.Text);
            profesore.nombre_completo = txtNom.Text;
            profesore.especialidad = txtEsp.Text;
            profesore.correo = txtCor.Text;
            profesore.telefono = txtTel.Text;
            profesorn.actualizarprofesor(profesore);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(GridView1.DataKeys[n].Value.ToString());
            profesore.id_profesor = xcod;
            profesorn.eliminarprofesor(profesore);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void btnPDF_Click(object sender, EventArgs e)
        {
            ProfesoresN profesorn = new ProfesoresN();
            DataTable dt = profesorn.mostrarprofesores().Tables[0];


            using (MemoryStream ms = new MemoryStream())
            {
                Document doc = new Document(PageSize.A4);
                PdfWriter writer = PdfWriter.GetInstance(doc, ms);

                doc.Open();


                Paragraph titulo = new Paragraph("Reporte de Profesores\n\n", FontFactory.GetFont(FontFactory.HELVETICA_BOLD, 18));
                titulo.Alignment = Element.ALIGN_CENTER;
                doc.Add(titulo);


                PdfPTable tabla = new PdfPTable(5);
                tabla.WidthPercentage = 100;

                tabla.AddCell("ID");
                tabla.AddCell("Nombre");
                tabla.AddCell("Especialidad");
                tabla.AddCell("Correo");
                tabla.AddCell("Telefono");

                foreach (DataRow row in dt.Rows)
                {
                    tabla.AddCell(row["id_profesor"].ToString());
                    tabla.AddCell(row["nombre_completo"].ToString());
                    tabla.AddCell(row["especialidad"].ToString());
                    tabla.AddCell(row["correo"].ToString());
                    tabla.AddCell(row["telefono"].ToString());
                }

                doc.Add(tabla);
                doc.Close();


                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", "attachment; filename=Profesores.pdf");
                Response.OutputStream.Write(ms.ToArray(), 0, ms.ToArray().Length);
                Response.Flush();
                Response.End();
            }
        }
    }
}