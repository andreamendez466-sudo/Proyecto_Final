<%@ Page Language="C#" AutoEventWireup="true"CodeBehind="Tecnicos.aspx.cs"Inherits="ProyectoFinalEquipos.UI.Tecnico" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Técnicos</title>
</head>
<body>
<form runat="server">

    <h2>Gestión de Técnicos</h2>

    <asp:TextBox ID="txtTecnicoID" runat="server" Placeholder="TecnicoID (para eliminar)" />
    <br /><br />

    <asp:TextBox ID="txtNombre" runat="server" Placeholder="Nombre del técnico" />
    <br /><br />

    <asp:TextBox ID="txtEspecialidad" runat="server" Placeholder="Especialidad" />
    <br /><br />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" OnClick="btnEliminar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <hr />

    <!-- SIN columnas manuales -->
    <asp:GridView ID="gvTecnicos" runat="server" AutoGenerateColumns="true" />

</form>
</body>
</html>

