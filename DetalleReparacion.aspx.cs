using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class DetalleReparacion : System.Web.UI.Page
    {
        DetalleDAL dal = new DetalleDAL();

        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvDetalles.DataSource = dal.GetDetalles();
            gvDetalles.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            dal.Insertar(
                int.Parse(txtReparacionID.Text),
                txtDescripcion.Text,
                DateTime.Parse(txtFechaInicio.Text),
                DateTime.Parse(txtFechaFin.Text)
            );

            btnListar_Click(null, null);
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            dal.Eliminar(int.Parse(txtDetalleID.Text));
            btnListar_Click(null, null);
        }
    }
}
    