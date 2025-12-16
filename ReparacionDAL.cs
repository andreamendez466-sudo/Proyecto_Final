using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ProyectoFinalEquipos.DAL
{
    public class ReparacionDAL
    {
        string cn = ConfigurationManager
            .ConnectionStrings["DefaultConnection"].ConnectionString;

        public DataTable GetReparaciones()
        {
            SqlDataAdapter da =
                new SqlDataAdapter("sp_GetReparaciones", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(int equipoID, DateTime fecha, string estado)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_InsertReparacion", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@EquipoID", equipoID);
                cmd.Parameters.AddWithValue("@FechaSolicitud", fecha);
                cmd.Parameters.AddWithValue("@Estado", estado);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Eliminar(int id)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_DeleteReparacion", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@ReparacionID", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}

