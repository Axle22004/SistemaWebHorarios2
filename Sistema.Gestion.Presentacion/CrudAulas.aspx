<%@ Page Language="C#"
    AutoEventWireup="true" 
    CodeBehind="CrudAulas.aspx.cs" 
    Inherits="Sistema.Gestion.Presentacion.CrudAulas" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Panel - Universidad</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
          .map-container {
    position: relative;
    width: 800px;
    margin: auto;
}

    .map-image {
        width: 100%;
        border-radius: 10px;
        box-shadow: 0 0 10px #ccc;
    }

    .hotspot {
        position: absolute;
        width: 20px;
        height: 20px;
        background: rgba(255, 0, 0, 0.6);
        border-radius: 50%;
        cursor: pointer;
    }

    .hotspot:hover {
        background: red;
    }

    .tooltip {
        position: absolute;
        top: -5px;
        left: 25px;
        background: #222;
        color: #fff;
        padding: 8px 12px;
        border-radius: 6px;
        font-size: 12px;
        display: none;
        white-space: nowrap;
        box-shadow: 0px 3px 10px rgba(0,0,0,0.2);
    }

    .hotspot:hover .tooltip {
        display: block;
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


        .card {
            width: 450px;
            padding: 15px;
            border-radius: 10px;
            background: #f4f4f4;
            margin-bottom: 50px;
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

            
        <h2> Estadísticas de Aulas</h2>

        <div class="card">
            <canvas id="ocupacionDia"></canvas>
        </div>

      
        <div class="card">
            <canvas id="masUsadas"></canvas>
        </div>

        
        <div class="card">
            <canvas id="menosUsadas"></canvas>
        </div>

        
        <div class="card">
            <canvas id="capacidad"></canvas>
        </div>


            <div class="map-container">
    <img src="imagen/pabellonB.png" class="map-image" />

    
    <div class="hotspot" style="top: 13%; left: 23%;">
        <div class="tooltip">Aula 1A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 13%; left: 37%;">
        <div class="tooltip">Aula 1B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 13%; left: 63%;">
        <div class="tooltip">Aula 2A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 13%; left: 77%;">
        <div class="tooltip">Aula 3B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 28%; left: 23%;">
        <div class="tooltip">Aula 4A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 28%; left: 77%;">
        <div class="tooltip">Aula 3B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 42%; left: 23%;">
        <div class="tooltip">Aula 5A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 42%; left: 77%;">
        <div class="tooltip">Aula 6A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 56%; left: 23%;">
        <div class="tooltip">Aula 6A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 56%; left: 77%;">
        <div class="tooltip">Aula 7B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 70%; left: 23%;">
        <div class="tooltip">Aula 9A<br>Capacidad: --<br>Estado: --</div>
    </div>

   
    <div class="hotspot" style="top: 70%; left: 77%;">
        <div class="tooltip">Aula 9A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 84%; left: 23%;">
        <div class="tooltip">Aula 10A<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 84%; left: 37%;">
        <div class="tooltip">Aula 10B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 84%; left: 63%;">
        <div class="tooltip">Aula 10B<br>Capacidad: --<br>Estado: --</div>
    </div>

    
    <div class="hotspot" style="top: 84%; left: 77%;">
        <div class="tooltip">Aula 11A<br>Capacidad: --<br>Estado: --</div>
    </div>
</div>

            <table class="auto-style1">
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>

                <asp:GridView ID="GridView1" runat="server" 
                    AllowPaging="True" AutoGenerateColumns="False" 
                    CellPadding="4" ForeColor="#333333" GridLines="None" 
                    ShowFooter="True"
                    DataKeyNames="id_aula"
                    OnPageIndexChanging="GridView1_PageIndexChanging" 
                    OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                    OnRowCommand="GridView1_RowCommand" 
                    OnRowDeleting="GridView1_RowDeleting" 
                    OnRowEditing="GridView1_RowEditing" 
                    OnRowUpdating="GridView1_RowUpdating">

                    <AlternatingRowStyle BackColor="White" />

                    <Columns>
                        <asp:TemplateField HeaderText="ID AULA">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtIdAula" runat="server" Text='<%# Bind("id_aula") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtIdAula" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("id_aula") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="NOMBRE DEL AULA">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtNombreAula" runat="server" Text='<%# Bind("nombre_aula") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtNombreAula" runat="server"></asp:TextBox>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("nombre_aula") %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="CAPACIDAD">
                            <EditItemTemplate>
                                <asp:TextBox ID="txtCapacidad" runat="server" Text='<%# Bind("capacidad") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtCapacidad" runat="server"></asp:TextBox>
                                <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Insertar">Insertar</asp:LinkButton>
                            </FooterTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("capacidad") %>'></asp:Label>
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



        // Total aulas del pabellón
        var totalAulas = 20;

        // Aulas ocupadas HOY
        var aulasOcupadas = 12;

        // Top aulas más usadas
        var aulasMasUsadas = ["5B", "4A", "3B", "1A"];
        var usosMas = [45, 38, 34, 29];

        // Aulas menos usadas
        var aulasMenosUsadas = ["7A", "2B", "10B", "9A"];
        var usosMenos = [5, 7, 8, 9];

        // Capacidad total vs ocupada
        var capacidadTotal = 800;
        var capacidadOcupada = 540;


        // ===============================
        // GRÁFICO 1: Porcentaje ocupación
        // ===============================
        new Chart(document.getElementById("ocupacionDia"), {
            type: 'doughnut',
            data: {
                labels: ["Ocupadas", "Libres"],
                datasets: [{
                    data: [aulasOcupadas, totalAulas - aulasOcupadas],
                    backgroundColor: ["#ff4d4d", "#4CAF50"]
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: "Ocupación de Aulas del Día"
                    }
                }
            }
        });

        // ===============================
        // GRÁFICO 2: Aulas más usadas
        // ===============================
        new Chart(document.getElementById("masUsadas"), {
            type: 'bar',
            data: {
                labels: aulasMasUsadas,
                datasets: [{
                    label: 'Cantidad de usos',
                    data: usosMas
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: "Aulas Más Usadas"
                    }
                }
            }
        });

        // ===============================
        // GRÁFICO 3: Aulas menos usadas
        // ===============================
        new Chart(document.getElementById("menosUsadas"), {
            type: 'bar',
            data: {
                labels: aulasMenosUsadas,
                datasets: [{
                    label: 'Cantidad de usos',
                    data: usosMenos
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: "Aulas Menos Usadas"
                    }
                }
            }
        });

        // ===============================
        // GRÁFICO 4: Capacidad total vs ocupada
        // ===============================
        new Chart(document.getElementById("capacidad"), {
            type: 'pie',
            data: {
                labels: ["Capacidad Ocupada", "Capacidad Libre"],
                datasets: [{
                    data: [capacidadOcupada, capacidadTotal - capacidadOcupada],
                    backgroundColor: ["#2196F3", "#9E9E9E"]
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: "Capacidad Total vs Ocupada"
                    }
                }
            }
        });


    </script>
</form>

</body>
</html>


