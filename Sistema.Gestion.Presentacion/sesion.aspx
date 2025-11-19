<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sesion.aspx.cs" Inherits="Sistema.Gestion.Presentacion.sesion" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="es">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Iniciar Sesión</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #7a2415, #9c3221, #7a2415);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }
        .container {
            width: 1350px; 
            height: 750px; 
            background: #f1f1f1;
            border-radius: 20px;
            display: flex;
            overflow: hidden;
            position: relative;
            z-index: 5;
            box-shadow: 0 12px 45px rgba(0,0,0,0.38);
            animation: fadeIn 0.7s ease-in-out;
        }

        @keyframes fadeIn {
            from { transform: translateY(30px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }
        .left-box {
            width: 48%;
            padding: 70px 70px;
            text-align: center;
            background: #fafafa;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .logo {
            width: 190px; 
            margin: 0 auto 25px auto;
        }

        .left-box h2 {
            font-size: 36px;
            margin-bottom: 40px;
            color: #333;
            font-weight: bold;
        }

        label {
            font-size: 17px;
            color: #555;
            font-weight: bold;
            text-align: left;
            display: block;
        }

        .asp-input {
            width: 100%;
            padding: 14px 6px;
            border: none;
            border-bottom: 3px solid #bbb;
            background: transparent;
            margin-bottom: 35px;
            font-size: 17px;
            transition: all 0.3s ease;
        }

        .asp-input:focus {
            border-bottom-color: #9c3221;
        }

        .asp-btn {
            width: 100%;
            padding: 16px;
            background: #7a2415;
            border: none;
            color: white;
            font-size: 20px;
            cursor: pointer;
            border-radius: 6px;
            margin-bottom: 18px;
            transition: 0.3s;
        }

        .asp-btn:hover {
            background: #9c3221;
            transform: scale(1.03);
        }

        .right-box {
            width: 52%;
            background-image: url('/imagen/portada.png');
            background-size: cover;
            background-position: center;
            filter: brightness(0.82);
            position: relative;
        }

        .overlay {
            position: absolute;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.38);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px;
            text-align: center;
        }

        .overlay h1 {
            color: white;
            font-size: 45px; 
            line-height: 1.2;
            font-weight: bold;
            text-shadow: 0 0 12px rgba(0,0,0,0.45);
        }
        .bg-bubbles {
            overflow: hidden !important;
            position: absolute;
            top: 0; left: 0;
            width: 100%;
            height: 100%;
            margin: 0; 
            padding: 0;
            z-index: 1;
        }

        .bg-bubbles li {
            position: absolute;
            list-style: none;
            display: block;
            width: 45px;
            height: 45px;
            background-color: rgba(255, 255, 255, 0.12);
            bottom: -160px;
            animation: bubbleUp 24s infinite linear;
            border-radius: 8px;
        }

        .radio { border-radius: 50%; }

        .bg-bubbles li:nth-child(1) { left: 10%; }
        .bg-bubbles li:nth-child(2) { left: 20%; width: 75px; height: 75px; animation-delay: 2s; animation-duration: 17s; }
        .bg-bubbles li:nth-child(3) { left: 25%; animation-delay: 4s; }
        .bg-bubbles li:nth-child(4) { left: 40%; width: 65px; height: 65px; background: rgba(255,255,255,0.22); }
        .bg-bubbles li:nth-child(5) { left: 70%; }
        .bg-bubbles li:nth-child(6) { left: 80%; width: 130px; height: 130px; animation-delay: 3s; }
        .bg-bubbles li:nth-child(7) { left: 32%; width: 150px; height: 150px; animation-delay: 7s; }
        .bg-bubbles li:nth-child(8) { left: 55%; width: 25px; height: 25px; animation-delay: 15s; }
        .bg-bubbles li:nth-child(9) { left: 25%; width: 16px; height: 16px; animation-delay: 2s; }
        .bg-bubbles li:nth-child(10) { left: 90%; width: 160px; height: 160px; animation-delay: 11s; }

        @keyframes bubbleUp {
            0% { transform: translateY(0); opacity: 0.4; }
            100% { transform: translateY(-800px) rotate(540deg); opacity: 0; }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="container">

            <div class="left-box">
                <img src="/imagen/universi.png" class="logo" />

                <h2>Iniciar Sesión</h2>

                <label>USUARIO</label>
                <asp:TextBox ID="txtUsu" runat="server" CssClass="asp-input"></asp:TextBox>

                <label>CONTRASEÑA</label>
                <asp:TextBox ID="txtCon" runat="server" TextMode="Password" CssClass="asp-input"></asp:TextBox>

                <asp:Button ID="btnAceptar" runat="server" Text="Iniciar" CssClass="asp-btn" OnClick="btnAceptar_Click" />
                <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="asp-btn" CausesValidation="false" OnClick="btnLimpiar_Click" />
            </div>

            <div class="right-box">
                <div class="overlay">
                    <h1>UNIVERSIDAD NACIONAL DE INGENIERÍA</h1>
                </div>
            </div>

        </div>

        <ul class="bg-bubbles">
            <li class="square"></li>
            <li class="radio"></li>
            <li class="square"></li>
            <li class="radio"></li>
            <li class="square"></li>
            <li class="radio"></li>
            <li class="square"></li>
            <li class="radio"></li>
            <li class="square"></li>
            <li class="radio"></li>
        </ul>

    </form>
</body>
</html>
