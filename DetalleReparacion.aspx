<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DetalleReparacion.aspx.cs"Inherits="ProyectoFinalEquipos.UI.DetalleReparacion" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Detalle Reparación</title>
</head>
<body>
<form runat="server">

    <h2>Detalle de Reparaciones</h2>

    <asp:TextBox ID="txtDetalleID" runat="server" Placeholder="DetalleID (para eliminar)" />
    <br /><br />

    <asp:TextBox ID="txtReparacionID" runat="server" Placeholder="ReparacionID" />
    <br /><br />

    <asp:TextBox ID="txtDescripcion" runat="server" Placeholder="Descripción" />
    <br /><br />

    <asp:TextBox ID="txtFechaInicio" runat="server" Placeholder="Fecha Inicio (yyyy-mm-dd)" />
    <br /><br />

    <asp:TextBox ID="txtFechaFin" runat="server" Placeholder="Fecha Fin (yyyy-mm-dd)" />
    <br /><br />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnEliminar" runat="server" Text="Eliminar" OnClick="btnEliminar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <hr />

    <!-- SIN columnas manuales -->
    <asp:GridView ID="gvDetalles" runat="server" AutoGenerateColumns="true" />

</form>
</body>
</html>
