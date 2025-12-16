using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ProyectoFinalEquipos.DAL
{
    public class AsignacionDAL
    {
        string cn = ConfigurationManager.ConnectionStrings["cn"].ConnectionString;

        public DataTable GetAsignaciones()
        {
            SqlDataAdapter da = new SqlDataAdapter("sp_GetAsignaciones", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(int reparacionId, int tecnicoId, System.DateTime fecha)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd = new SqlCommand("sp_InsertAsignacion", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@ReparacionID", reparacionId);
                cmd.Parameters.AddWithValue("@TecnicoID", tecnicoId);
                cmd.Parameters.AddWithValue("@FechaAsignacion", fecha);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}

