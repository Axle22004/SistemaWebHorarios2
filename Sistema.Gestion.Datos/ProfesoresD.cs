using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.ApplicationBlocks.Data;
using System.Data;
using System.Data.SqlClient;
using Sistema.Gestion.Entidad;

namespace Sistema.Gestion.Datos
{
    public class ProfesoresD:cnx
    {
        public DataSet mostrarprofesores()
        {
            return SqlHelper.ExecuteDataset(con, "mostrarprofesores");
        }

        public DataSet buscarprofesor(ProfesoresE pro)
        {
            return SqlHelper.ExecuteDataset(con, "buscarprofesor", pro.id_profesor);
        }

        public void insertarprofesor(ProfesoresE pro)
        {
            SqlHelper.ExecuteNonQuery(con, "insertarprofesor", pro.nombre_completo, pro.especialidad,
                pro.correo, pro.telefono);


        }

        public void actualizarprofesor(ProfesoresE pro)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarprofesor", pro.id_profesor, pro.nombre_completo, pro.especialidad,
                pro.correo, pro.telefono);


        }

        public void eliminarprofesor(ProfesoresE pro)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarprofesor", pro.id_profesor);
        }

        public int contarProfesores()
        {
            return (int)SqlHelper.ExecuteScalar(con, "contarProfesores");
        }


        public int contarEspecialidades()
        {
            return (int)SqlHelper.ExecuteScalar(con, "contarEspecialidades");
        }
    }
}
