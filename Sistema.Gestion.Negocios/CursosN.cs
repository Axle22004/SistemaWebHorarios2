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
    public class CursosN
    {
        CursosD cursosd = new CursosD();
        CursosE cursose = new CursosE();

        public DataSet mostrarCursos()
        {
            return cursosd.mostrarCursos();
        }

        public DataSet buscarCurso(CursosE cur)
        {
            return cursosd.buscarCurso(cur);
        }

        public void insertarCurso(CursosE cur)
        {
            cursosd.insertarCurso(cur);
        }

        public void actualizarCurso(CursosE cur)
        {
            cursosd.actualizarCurso(cur);
        }

        public void eliminarCurso(CursosE cur)
        {
            cursosd.eliminarCurso(cur);
        }
        public int ObtenerTotalCursos()
        {
            return cursosd.contarCursos();
        }

        public DataTable ObtenerModalidades()
        {
            DataSet ds = cursosd.obtenerModalidades();
            return ds.Tables[0];
        }

        public int ObtenerTotalSecciones()
        {
            return cursosd.contarSecciones();
        }
    }
}
