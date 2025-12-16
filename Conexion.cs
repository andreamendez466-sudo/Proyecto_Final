using System.Data.SqlClient;

namespace ProyectoFinalEquipos.DAL
{
    public class Conexion
    {
        private static string cadena =
            "Server=localhost;Database=ReparacionesDB;Integrated Security=True;";

        public static SqlConnection Conectar()
        {
            return new SqlConnection(cadena);
        }
    }
}
