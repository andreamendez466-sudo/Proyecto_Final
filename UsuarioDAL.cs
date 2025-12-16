using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ProyectoFinalEquipos.DAL
{
    public class UsuarioDAL
    {
        string cn = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;

        public DataTable GetUsuarios()
        {
            SqlDataAdapter da = new SqlDataAdapter("sp_GetUsuarios", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(string nombre, string correo, string telefono)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd = new SqlCommand("sp_InsertUsuario", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Nombre", nombre);
                cmd.Parameters.AddWithValue("@Correo", correo);
                cmd.Parameters.AddWithValue("@Telefono", telefono);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Eliminar(int id)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd = new SqlCommand("sp_DeleteUsuario", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@UsuarioID", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
