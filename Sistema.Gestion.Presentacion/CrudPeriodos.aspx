<%@ Page Language="C#"
    AutoEventWireup="true" 
    CodeBehind="CrudPeriodos.aspx.cs" 
    Inherits="Sistema.Gestion.Presentacion.CrudPeriodos" %>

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


         #miniCalendarContainer {
        width: 240px;
        padding: 15px;
        border: 1px solid #ddd;
        border-radius: 10px;
        font-family: Arial;
    }
    #miniCalendar {
        display: grid;
        grid-template-columns: repeat(7, 1fr);
        gap: 5px;
        margin-top: 10px;
    }
    .day {
        text-align: center;
        padding: 5px;
        font-size: 13px;
    }
    .mark-start {
        background: #4caf50;
        color: white;
        border-radius: 50%;
    }
    .mark-end {
        background: #f44336;
        color: white;
        border-radius: 50%;
    }
    .mark-today {
        background: #ffeb3b;
        border-radius: 50%;
    }




        .cards-container {
        display: flex;
        flex-wrap: wrap;
        gap: 20px;
        margin-top: 20px;
    }

        .period-card {
            width: 260px;
            background: #ffffff;
            padding: 20px;
            border-radius: 16px;
            box-shadow: 0px 4px 18px rgba(0, 0, 0, 0.1);
            transition: transform .3s ease, box-shadow .3s ease;
        }

        .period-card:hover {
            transform: translateY(-5px);
            box-shadow: 0px 8px 24px rgba(0, 0, 0, 0.15);
        }

        .period-card h3 {
            margin-top: 0;
            font-size: 20px;
            color: #333;
        }

        .period-card p {
            margin: 5px 0;
            font-size: 14px;
        }

        .badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
            color: white;
            margin-top: 10px;
        }

        .badge.activo { background: #28a745; }
        .badge.inactivo { background: #dc3545; }
        .badge.pendiente { background: #ffc107; color: #333; }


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
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>

        <tr>
            <td>&nbsp;</td>
            <td>

             

                <h2>📅 Lista de Períodos</h2>

                <div class="cards-container">
                    <asp:Repeater ID="RepeaterPeriodos" runat="server">
                        <ItemTemplate>
                            <div class="period-card">
                                <h3><%# Eval("nombre_periodo") %></h3>

                                <p>📆 <b>Inicio:</b> <%# Eval("fecha_inicio") %></p>
                                <p>⏳ <b>Fin:</b> <%# Eval("fecha_fin") %></p>

                                <span class='<%# "badge " + Eval("estado").ToString().ToLower() %>'>
                                    <%# Eval("estado") %>
                                </span>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" AutoGenerateColumns="False" 
                    CellPadding="4" ForeColor="#333333" GridLines="None" 
                    ShowFooter="True"
                    DataKeyNames="id_periodo"
                    OnPageIndexChanging="GridView1_PageIndexChanging" 
                    OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                    OnRowCommand="GridView1_RowCommand" 
                    OnRowDeleting="GridView1_RowDeleting" 
                    OnRowEditing="GridView1_RowEditing" 
                    OnRowUpdating="GridView1_RowUpdating" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnRowDataBound="GridView1_RowDataBound">

                    <AlternatingRowStyle BackColor="White" />

                    <Columns>

                        <asp:TemplateField HeaderText="ID DE PERIODO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtIdPeriodo" runat="server" Text='<%# Bind("id_periodo") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtIdPeriodo" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("id_periodo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="NOMBRE DEL PERIODO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtNombrePeriodo" runat="server" Text='<%# Bind("nombre_periodo") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtNombrePeriodo" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("nombre_periodo") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="FECHA DE INICIO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtFechaInicio" runat="server" Text='<%# Bind("fecha_inicio") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtFechaInicio" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("fecha_inicio") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="FECHA FINAL">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtFechaFin" runat="server" Text='<%# Bind("fecha_fin") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtFechaFin" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Bind("fecha_fin") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="ESTADO">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEstado" runat="server" Text='<%# Bind("estado") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtEstado" runat="server"></asp:TextBox>
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Insertar">Insertar</asp:LinkButton>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label5" runat="server" Text='<%# Bind("estado") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        
                        <asp:TemplateField HeaderText="DÍAS TOTALES">
                            <ItemTemplate>
                                <asp:Label ID="lblDiasTotales" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="TRANSCURRIDOS">
                            <ItemTemplate>
                                <asp:Label ID="lblTranscurridos" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="FALTANTES">
                            <ItemTemplate>
                                <asp:Label ID="lblFaltantes" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="AVANCE">
                            <ItemTemplate>
                                <asp:Label ID="lblPorcentaje" runat="server"></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="PROGRESO">
                            <ItemTemplate>
                                <div style="width:120px; background:#ddd; border-radius:6px;">
                                    <div id="barProgress" runat="server"
                                         style="height:10px; width:0%; background:green; border-radius:6px;">
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>


                        <asp:TemplateField HeaderText="ESTADO AUTO">
                            <ItemTemplate>
                                <asp:Label ID="lblEstadoCalc" runat="server"></asp:Label>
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

                <asp:Label ID="lblMensaje" runat="server"></asp:Label>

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

     


        function showToast(message) {
            var container = document.getElementById("toastContainer");

            var toast = document.createElement("div");
            toast.className = "toast";
            toast.innerHTML = message;

            container.appendChild(toast);

            // Mostrar animación
            setTimeout(function () {
                toast.classList.add("show");
            }, 100);

            // Ocultar y eliminar a los 5 segundos
            setTimeout(function () {
                toast.classList.remove("show");
                setTimeout(function () {
                    container.removeChild(toast);
                }, 500);
            }, 5000);
        }

        function mostrarToast(mensaje, tipo) {
            let colorFondo = (tipo === "exito") ? "#28a745" : "#dc3545";

            let toast = document.createElement("div");
            toast.style.position = "relative";
            toast.style.marginTop = "10px";
            toast.style.padding = "12px 18px";
            toast.style.background = colorFondo;
            toast.style.color = "white";
            toast.style.borderRadius = "6px";
            toast.style.boxShadow = "0px 4px 12px rgba(0,0,0,0.25)";
            toast.style.fontSize = "15px";
            toast.style.opacity = "0";
            toast.style.transition = "opacity 0.5s";
            toast.innerText = mensaje;

            document.getElementById("toastContainer").appendChild(toast);

            setTimeout(() => toast.style.opacity = "1", 50);

            setTimeout(() => {
                toast.style.opacity = "0";
                setTimeout(() => toast.remove(), 500);
            }, 5000);
        }

    </script>
</form>

</body>
</html>

