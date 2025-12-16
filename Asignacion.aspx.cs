using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class Asignacion : System.Web.UI.Page
    {
        AsignacionDAL dal = new AsignacionDAL();

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvAsignaciones.DataSource = dal.GetAsignaciones();
            gvAsignaciones.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            dal.Insertar(
                int.Parse(txtReparacionID.Text),
                int.Parse(txtTecnicoID.Text),
                DateTime.Parse(txtFecha.Text)
            );

            btnListar_Click(null, null);
        }
    }
}
