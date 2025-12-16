using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ProyectoFinalEquipos.DAL
{
    public class TecnicoDAL
    {
        string cn = ConfigurationManager
            .ConnectionStrings["DefaultConnection"].ConnectionString;

        public DataTable GetTecnicos()
        {
            SqlDataAdapter da =
                new SqlDataAdapter("sp_GetTecnicos", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(string nombre, string especialidad)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_InsertTecnico", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@Nombre", nombre);
                cmd.Parameters.AddWithValue("@Especialidad", especialidad);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Eliminar(int id)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_DeleteTecnico", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@TecnicoID", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
