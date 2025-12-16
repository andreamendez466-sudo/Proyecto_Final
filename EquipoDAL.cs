using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ProyectoFinalEquipos.DAL
{
    public class EquipoDAL
    {
        string cn = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;

        public DataTable GetEquipos()
        {
            SqlDataAdapter da = new SqlDataAdapter("sp_GetEquipos", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(string tipo, string modelo, int usuarioId)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd = new SqlCommand("sp_InsertEquipo", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Tipo", tipo);
                cmd.Parameters.AddWithValue("@Modelo", modelo);
                cmd.Parameters.AddWithValue("@UsuarioID", usuarioId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}

