<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="ProyectoFinalEquipos.UI.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>
    <link href="~/Content/site.css" rel="stylesheet" />
</head>
<body>
<form runat="server" class="card">

    <h2>Iniciar Sesión</h2>

    <asp:TextBox ID="txtCorreo" runat="server" placeholder="Correo" />
    <asp:Button ID="btnLogin" runat="server" Text="Entrar" OnClick="btnLogin_Click" />

</form>
</body>
</html>
