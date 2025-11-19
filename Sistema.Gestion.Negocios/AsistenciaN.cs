using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Sistema.Gestion.Entidad;
using Sistema.Gestion.Datos;
using System.Data;

namespace Sistema.Gestion.Negocios
{
    public class AsistenciaN
    {
        AsistenciaD asistenciad = new AsistenciaD();
        AsistenciaE asistenciae = new AsistenciaE();

        public DataSet mostrarAsistencia()
        {
            return asistenciad.mostrarAsistencias();
        }

        public DataSet buscarAsistencia(AsistenciaE asi)
        {
            return asistenciad.buscarAsistencia(asi);
        }

        public void insertarAsistencia(AsistenciaE asi)
        {
            asistenciad.insertarAsistencia(asi);
        }

        public void actualizarAsistencia(AsistenciaE asi)
        {
            asistenciad.actualizarAsistencia(asi);
        }

        public void eliminarAsistencia(AsistenciaE asi)
        {
            asistenciad.eliminarAsistencia(asi);
        }
    }
}
