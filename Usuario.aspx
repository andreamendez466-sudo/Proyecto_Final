<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Usuario.aspx.cs"
    Inherits="ProyectoFinalEquipos.UI.Usuario" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Usuarios</title>
    <link href="~/Content/site.css" rel="stylesheet" />
</head>
<body>

<form runat="server" class="card">

    <h2>Usuarios</h2>

    <asp:TextBox ID="txtNombre" runat="server" placeholder="Nombre" />
    <asp:TextBox ID="txtCorreo" runat="server" placeholder="Correo" />
    <asp:TextBox ID="txtTelefono" runat="server" placeholder="Teléfono" />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <asp:GridView ID="gvUsuarios" runat="server" AutoGenerateColumns="true" />

</form>

</body>
</html>
