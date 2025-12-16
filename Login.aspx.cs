using System;

namespace ProyectoFinalEquipos.UI
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("Asignacion.aspx");
        }
    }
}
