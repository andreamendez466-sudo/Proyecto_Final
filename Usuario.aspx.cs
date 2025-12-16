using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class Usuario : System.Web.UI.Page
    {
        UsuarioDAL dal = new UsuarioDAL();

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvUsuarios.DataSource = dal.GetUsuarios();
            gvUsuarios.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            dal.Insertar(
                txtNombre.Text,
                txtCorreo.Text,
                txtTelefono.Text
            );

            btnListar_Click(null, null);
        }
    }
}
