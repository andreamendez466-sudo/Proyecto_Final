using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ProyectoFinalEquipos.DAL
{
    public class DetalleDAL
    {
        string cn = ConfigurationManager
            .ConnectionStrings["DefaultConnection"].ConnectionString;

        public DataTable GetDetalles()
        {
            SqlDataAdapter da =
                new SqlDataAdapter("sp_GetDetalles", cn);
            da.SelectCommand.CommandType = CommandType.StoredProcedure;

            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }

        public void Insertar(int reparacionID, string descripcion, DateTime inicio, DateTime fin)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_InsertDetalle", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@ReparacionID", reparacionID);
                cmd.Parameters.AddWithValue("@Descripcion", descripcion);
                cmd.Parameters.AddWithValue("@FechaInicio", inicio);
                cmd.Parameters.AddWithValue("@FechaFin", fin);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Eliminar(int id)
        {
            using (SqlConnection con = new SqlConnection(cn))
            {
                SqlCommand cmd =
                    new SqlCommand("sp_DeleteDetalle", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.AddWithValue("@DetalleID", id);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
