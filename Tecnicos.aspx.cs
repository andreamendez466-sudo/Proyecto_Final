using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class Tecnico : System.Web.UI.Page
    {
        TecnicoDAL dal = new TecnicoDAL();
        private object txtTecnicoID;

        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvTecnicos.DataSource = dal.GetTecnicos();
            gvTecnicos.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            dal.Insertar(
                txtNombre.Text,
                txtEspecialidad.Text
            );

            btnListar_Click(null, null);
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            dal.Eliminar(int.Parse(txtTecnicoID.Text));
            btnListar_Click(null, null);
        }
    }
}
