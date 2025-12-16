<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Equipo.aspx.cs"
    Inherits="ProyectoFinalEquipos.UI.Equipo" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Equipos</title>
    <link href="~/Content/site.css" rel="stylesheet" />
</head>
<body>

<form runat="server" class="card">

    <h2>Equipos</h2>

    <asp:TextBox ID="txtTipo" runat="server" placeholder="Tipo de Equipo" />
    <asp:TextBox ID="txtModelo" runat="server" placeholder="Modelo" />

    <asp:DropDownList ID="ddlUsuarios" runat="server" />

    <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" />
    <asp:Button ID="btnListar" runat="server" Text="Listar" OnClick="btnListar_Click" />

    <asp:GridView ID="gvEquipos" runat="server" AutoGenerateColumns="true" />

</form>

</body>
</html>
