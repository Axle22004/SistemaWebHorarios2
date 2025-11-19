using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Configuration;


namespace Sistema.Gestion.Datos
{
    public class cnx
    {
        public static string con = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
    }
}
