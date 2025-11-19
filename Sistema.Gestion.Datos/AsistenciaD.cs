using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.ApplicationBlocks.Data;
using System.Data;
using Sistema.Gestion.Entidad;

namespace Sistema.Gestion.Datos
{
    public class AsistenciaD:cnx
    {
        public DataSet mostrarAsistencias()
        {
            return SqlHelper.ExecuteDataset(con, "mostrarasistencia");
        }


        public DataSet buscarAsistencia(AsistenciaE asi)
        {
            return SqlHelper.ExecuteDataset(con, "buscarasistencia", asi.id_asistencia);
        }


        public void insertarAsistencia(AsistenciaE asi)
        {
            SqlHelper.ExecuteNonQuery(con, "insertarasistencia", asi.id_profesor, asi.fecha, asi.estado, asi.observacion);
        }


        public void actualizarAsistencia(AsistenciaE asi)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarasistencia", asi.id_asistencia, asi.id_profesor, asi.fecha, asi.estado, asi.observacion);
        }


        public void eliminarAsistencia(AsistenciaE asi)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarasistencia", asi.id_asistencia);
        }
    }
}
