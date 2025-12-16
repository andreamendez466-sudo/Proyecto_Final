<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Asignacion.aspx.cs"
    Inherits="ProyectoFinalEquipos.UI.Asignacion" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Asignaciones</title>
    <link href="~/Content/site.css" rel="stylesheet" />
</head>
<body>

<form runat="server" class="card">

    <h2>Asignaciones</h2>

    <asp:TextBox ID="txtReparacionID" runat="server" placeholder="ReparacionID" />
    <asp:TextBox ID="txtTecnicoID" runat="server" placeholder="TecnicoID" />
    <asp:TextBox ID="txtFecha" runat="server" placeholder="yyyy-mm-dd" />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <asp:GridView ID="gvAsignaciones" runat="server" AutoGenerateColumns="true" />

</form>

</body>
</html>
