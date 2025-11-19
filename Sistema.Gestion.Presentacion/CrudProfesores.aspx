<%@ Page Language="C#" 
    AutoEventWireup="true" 
    CodeBehind="CrudProfesores.aspx.cs" 
    Inherits="Sistema.Gestion.Presentacion.CrudProfesores" %>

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
        .contenedor-tabla {
        width: 95%;
        margin: 20px auto;
        background: #ffffff;
        border-radius: 10px;
        padding: 20px;
        box-shadow: 0px 0px 10px rgba(0,0,0,0.15);
    }

    /* GridView */
    .gridview th {
        background-color: #0f4d41 !important;
        color: white !important;
        padding: 10px !important;
        text-align: center;
    }

    .gridview td {
        padding: 8px !important;
        text-align: center;
    }

    /* Alternar filas */
    .gridview .alt {
        background-color: #f1f1f1 !important;
    }

    /* TextBox del footer */
    .footer-input {
        width: 95%;
        padding: 6px;
        border: 1px solid #888;
        border-radius: 6px;
    }

    /* Botón Insertar */
    .btn-insertar {
        background-color: #0f4d41;
        color: white;
        padding: 8px 14px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: bold;
        display: inline-block;
        margin-top: 4px;
    }

    .btn-insertar:hover {
        background-color: #0a362d;
    }


        .auto-style9 {
            height: 29px;
        }




  .dashboard-cards {
    display: flex;
    gap: 20px;
    flex-wrap: wrap;
}

.card-resumen {
    width: 240px;
    padding: 22px;
    border-radius: 16px;
    color: white;
    box-shadow: 0 6px 18px rgba(0,0,0,0.15);
    text-align: center;
    transition: transform 0.2s ease, box-shadow 0.2s ease;
    font-family: Arial, sans-serif;
}

.card-resumen:hover {
    transform: translateY(-6px);
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

.card-resumen .icon {
    font-size: 42px;
    margin-bottom: 12px;
}

.card-resumen .title {
    font-size: 18px;
    font-weight: 600;
}

.card-resumen .value {
    font-size: 36px;
    font-weight: bold;
    margin-top: 8px;
}

/* COLORES INDIVIDUALES */
.card-blue {
    background: linear-gradient(135deg, #1b65a7, #3d8fde);
}

.card-green {
    background: linear-gradient(135deg, #1e9b54, #41d77a);
}

.card-yellow {
    background: linear-gradient(135deg, #d7a21e, #f8cb4e);
    color: #4a3c00;
}

.card-red {
    background: linear-gradient(135deg, #c62828, #ff4f4f);
}


        .auto-style10 {
            text-align: left;
        }
        .auto-style11 {
            height: 29px;
            text-align: left;
        }






        .modal-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
            display: flex;
            justify-content: center;
            align-items: center;
            z-index: 99999;
        }

.modal-container {
    background: white;
    width: 450px;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.2);
    animation: fadeIn 0.3s ease-in-out;
}

.modal-title {
    font-size: 22px;
    margin-bottom: 10px;
}

.btn-cerrar {
    margin-top: 15px;
    background: #dc3545;
    border: none;
    padding: 10px 17px;
    color: white;
    border-radius: 6px;
    cursor: pointer;
}

.btn-cerrar:hover {
    background: #b82c3a;
}

@keyframes fadeIn {
    from { transform: scale(0.8); opacity: 0; }
    to   { transform: scale(1); opacity: 1; }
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

            

    <table class="auto-style1">
        <tr>
            <td class="auto-style9"></td>
            <td class="auto-style11">
                <div class="auto-style10">
                <br />

                </div>

                <div class="cards-container">

    <div class="dashboard-cards">

    
        <div class="card-resumen card-blue">
            <div class="icon"><i class="fa-solid fa-chalkboard-user"></i></div>
            <div class="title" style="text-align: center">Profesores Totales</div>
            <div class="value" style="text-align: center"><asp:Label ID="lblTotalProfesores" runat="server" Text="0"></asp:Label></div>
        </div>

    
        <div class="card-resumen card-green">
            <div class="icon"><i class="fa-solid fa-book"></i></div>
            <div class="title">Especialidades</div>
            <div class="value" style="text-align: center"><asp:Label ID="lblEspecialidades" runat="server" Text="0"></asp:Label></div>
        </div>

    </div>

    

</div>

                <br />
            </td>
        </tr>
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
                    DataKeyNames="id_profesor">

                    <AlternatingRowStyle BackColor="White" />

                    <Columns>

                        <asp:TemplateField HeaderText="ID PROFESOR">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtIdProfesor" runat="server" Text='<%# Bind("id_profesor") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtIdProfesor" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("id_profesor") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="NOMBRE">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtNombre" runat="server" Text='<%# Bind("nombre_completo") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtNombre" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("nombre_completo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="ESPECIALIDAD">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEspecialidad" runat="server" Text='<%# Bind("especialidad") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtEspecialidad" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("especialidad") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="CORREO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtCorreo" runat="server" Text='<%# Bind("correo") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtCorreo" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Bind("correo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="TELEFONO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtTelefono" runat="server" Text='<%# Bind("telefono") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtTelefono" runat="server"></asp:TextBox>
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Insertar">Insertar</asp:LinkButton>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label5" runat="server" Text='<%# Bind("telefono") %>'></asp:Label>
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
            <asp:Button ID="btnPDF" runat="server" Text="Descargar PDF" OnClick="btnPDF_Click" CssClass="btn btn-danger" />

        </div>

    </div>

    <div class="footer">
        © 2025 Universidad. Todos los derechos reservados.
    </div>

</form>
    <script>
        function mostrarFicha(nombre, especialidad, correo, telefono) {
            document.getElementById("fichaNombre").innerText = nombre;
            document.getElementById("fichaEspecialidad").innerText = especialidad;
            document.getElementById("fichaCorreo").innerText = correo;
            document.getElementById("fichaTelefono").innerText = telefono;

            document.getElementById("modalFicha").style.display = "flex";
        }

        function cerrarFicha() {
            document.getElementById("modalFicha").style.display = "none";
        }

        function descargarFichaPDF() {
            __doPostBack('btnDescargarPDF', '');
        }

        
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

</body>
</html>





