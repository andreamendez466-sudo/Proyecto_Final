<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reparacion.aspx.cs" Inherits="ProyectoFinalEquipos.UI.Reparacion" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Reparaciones</title>
</head>
<body>
<form runat="server">

    <h2>Gestión de Reparaciones</h2>

    <asp:TextBox ID="txtReparacionID" runat="server" Placeholder="ReparacionID (para eliminar)" />
    <br /><br />

    <asp:TextBox ID="txtEquipoID" runat="server" Placeholder="EquipoID" />
    <br /><br />

    <asp:TextBox ID="txtFecha" runat="server" Placeholder="Fecha Solicitud (yyyy-mm-dd)" />
    <br /><br />

    <asp:TextBox ID="txtEstado" runat="server" Placeholder="Estado" />
    <br /><br />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" OnClick="btnEliminar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <hr />

    
    <asp:GridView ID="gvReparaciones" runat="server" AutoGenerateColumns="true" />

</form>
</body>
</html>
