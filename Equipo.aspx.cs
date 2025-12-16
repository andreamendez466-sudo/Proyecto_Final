using System;
using ProyectoFinalEquipos.DAL;

namespace ProyectoFinalEquipos.UI
{
    public partial class Equipo : System.Web.UI.Page
    {
        EquipoDAL eDal = new EquipoDAL();
        UsuarioDAL uDal = new UsuarioDAL();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                CargarUsuarios();
        }

        void CargarUsuarios()
        {
            ddlUsuarios.DataSource = uDal.GetUsuarios();
            ddlUsuarios.DataTextField = "Nombre";
            ddlUsuarios.DataValueField = "UsuarioID";
            ddlUsuarios.DataBind();
        }

        protected void btnListar_Click(object sender, EventArgs e)
        {
            gvEquipos.DataSource = eDal.GetEquipos();
            gvEquipos.DataBind();
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            eDal.Insertar(
                txtTipo.Text,
                txtModelo.Text,
                int.Parse(ddlUsuarios.SelectedValue)
            );

            btnListar_Click(null, null);
        }
    }
}

