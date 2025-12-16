using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class Reparacion : System.Web.UI.Page
    {
        ReparacionDAL dal = new ReparacionDAL();

        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvReparaciones.DataSource = dal.GetReparaciones();
            gvReparaciones.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            dal.Insertar(
                int.Parse(txtEquipoID.Text),
                DateTime.Parse(txtFecha.Text),
                txtEstado.Text
            );

            btnListar_Click(null, null);
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            dal.Eliminar(int.Parse(txtReparacionID.Text));
            btnListar_Click(null, null);
        }
    }
}

