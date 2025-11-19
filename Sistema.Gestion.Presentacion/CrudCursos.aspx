<%@ Page Language="C#"
    AutoEventWireup="true" 
    CodeBehind="CrudCursos.aspx.cs" 
    Inherits="Sistema.Gestion.Presentacion.CrudCursos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Panel - Universidad</title>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #f3f3f3;
        }

        .header {
            background: #7A0000;
            padding: 15px;
            color: #fff;
            font-size: 22px;
            text-align: center;
            font-weight: bold;
            letter-spacing: 1px;
        }

        .layout {
            display: flex;
            height: calc(100vh - 120px);
        }

        .sidebar {
            width: 230px;
            background: #990000;
            color: white;
            padding-top: 30px;
            display: flex;
            flex-direction: column;
            box-shadow: 2px 0px 10px rgba(0,0,0,0.2);
        }

        .sidebar a {
            padding: 14px 20px;
            display: flex;
            align-items: center;
            font-size: 16px;
            color: #fff;
            text-decoration: none;
            transition: 0.3s;
            border-bottom: 1px solid #b30000;
        }

        .sidebar a:hover {
            background: #b30000;
            padding-left: 30px;
        }

        .sidebar i {
            margin-right: 10px;
        }

        .content {
            flex: 1;
            padding: 25px;
            overflow-y: auto;
            background: #fff;
        }

        .footer {
            background: #7A0000;
            padding: 12px;
            text-align: center;
            color: #fff;
            font-size: 14px;
            letter-spacing: 0.5px;
        }
        #reloj {
    position: absolute;
    right: 25px;
    top: 15px;
    font-size: 15px;
    text-align: right;
    line-height: 17px;
    color: #ffdddd;
}

#reloj #hora {
    font-size: 17px;
    font-weight: bold;
    display: block;
}

#reloj #fecha {
    font-size: 13px;
    opacity: 0.8;
}
    </style>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>
</head>
<body>

<form id="form2" runat="server">

    <div class="header">UNIVERSIDAD NACIONAL DE INGENIERÍA</div>

    <div id="reloj">
        <span id="hora"></span>
        <span id="fecha"></span>
    </div>


    <div class="layout">

        <div class="sidebar">

            <a href="CrudProfesores.aspx">
                <i class="fa-solid fa-user-tie"></i> Profesores
            </a>

            <a href="CrudCursos.aspx">
                <i class="fa-solid fa-book"></i> Cursos
            </a>

            <a href="CrudAulas.aspx">
                <i class="fa-solid fa-school"></i> Aulas
            </a>

            <a href="CrudPeriodos.aspx">
                <i class="fa-solid fa-calendar-days"></i> Periodo
            </a>

            <a href="CrudHorarios.aspx">
                <i class="fa-solid fa-clock"></i> Horarios
            </a>

            <a href="CrudAsistencia.aspx">
                <i class="fa-solid fa-clipboard-check"></i> Asistencia
            </a>

            <asp:LoginStatus ID="LoginStatus1" runat="server" />

        </div>

        <div class="content">

            <h3>📊 Estadísticas de Cursos</h3>

            <table class="table table-bordered table-striped" style="width: 60%;">
                <tr>
                    <th style="background-color: #800000; color: #FFFFFF;">Indicador</th>
                    <th style="background-color: #800000; color: #FFFFFF;">Valor</th>
                </tr>

                <tr>
                    <td>Total de Cursos</td>
                    <td><asp:Label ID="lblTotalCursos" runat="server" Text="0"></asp:Label></td>
                </tr>

                <tr>
                    <td>Total de Secciones</td>
                    <td><asp:Label ID="lblTotalSecciones" runat="server" Text="0"></asp:Label></td>
                </tr>

                
            </table>

                <h3> Modalidades Disponibles</h3>

                <asp:GridView ID="gvModalidades" runat="server" AutoGenerateColumns="True" 
                    CssClass="table table-bordered table-hover">
                </asp:GridView>

            <table class="auto-style1">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" 
                    AutoGenerateColumns="False"
                    CellPadding="4" 
                    ForeColor="#333333" 
                    GridLines="None" 
                    ShowFooter="True"
                    OnPageIndexChanging="GridView1_PageIndexChanging"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    OnRowCommand="GridView1_RowCommand"
                    OnRowDeleting="GridView1_RowDeleting"
                    OnRowEditing="GridView1_RowEditing"
                    OnRowUpdating="GridView1_RowUpdating"
                    DataKeyNames="id_curso">

                    <AlternatingRowStyle BackColor="White" />

                    <Columns>

                        <asp:TemplateField HeaderText="ID CURSO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtIdCurso" runat="server" Text='<%# Bind("id_curso") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtIdCurso" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("id_curso") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="NOMBRE DEL CURSO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtNombreCurso" runat="server" Text='<%# Bind("nombre_curso") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtNombreCurso" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("nombre_curso") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="CODIGO DEL CURSO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtCodCurso" runat="server" Text='<%# Bind("codigo_curso") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtCodCurso" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("codigo_curso") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="SECCION">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtSeccion" runat="server" Text='<%# Bind("seccion") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtSeccion" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Bind("seccion") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="MODALIDAD">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtModalidad" runat="server" Text='<%# Bind("modalidad") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtModalidad" runat="server"></asp:TextBox>
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Insertar">Insertar</asp:LinkButton>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label5" runat="server" Text='<%# Bind("modalidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:CommandField ShowEditButton="True" />
                        <asp:CommandField ShowDeleteButton="True" />

                    </Columns>

                    <EditRowStyle BackColor="#7C6F57" />
                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#E3EAEB" />
                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                    <SortedAscendingCellStyle BackColor="#F8FAFA" />
                    <SortedAscendingHeaderStyle BackColor="#246B61" />
                    <SortedDescendingCellStyle BackColor="#D4DFE1" />
                    <SortedDescendingHeaderStyle BackColor="#15524A" />

                </asp:GridView>

            </td>
        </tr>
    </table>

        </div>

    </div>

    <div class="footer">
        © 2025 Universidad. Todos los derechos reservados.
    </div>
    <script>
       function actualizarReloj() {
           let ahora = new Date();

           let h = ahora.getHours().toString().padStart(2, "0");
           let m = ahora.getMinutes().toString().padStart(2, "0");
           let s = ahora.getSeconds().toString().padStart(2, "0");

           let dias = ["Domingo", "Lunes", "Martes", "Miércoles", "Jueves", "Viernes", "Sabado"];
           let meses = ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"];

           let diaSemana = dias[ahora.getDay()];
           let dia = ahora.getDate();
           let mes = meses[ahora.getMonth()];
           let año = ahora.getFullYear();

           document.getElementById("hora").textContent = `${h}:${m}:${s}`;
           document.getElementById("fecha").textContent = `${diaSemana}, ${dia} de ${mes} ${año}`;
       }

       setInterval(actualizarReloj, 1000);
       actualizarReloj();
    </script>
</form>

</body>
</html>




