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
    public class CursosD:cnx
    {
        public DataSet mostrarCursos()
        {
            return SqlHelper.ExecuteDataset(con, "mostrarcursos");
        }


        public DataSet buscarCurso(CursosE cur)
        {
            return SqlHelper.ExecuteDataset(con, "buscarcurso", cur.id_curso);
        }


        public void insertarCurso(CursosE cur)
        {
            SqlHelper.ExecuteNonQuery(con, "insertarcurso", cur.nombre_curso, cur.codigo_curso, cur.seccion, cur.modalidad);
        }


        public void actualizarCurso(CursosE cur)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarcurso", cur.id_curso, cur.nombre_curso, cur.codigo_curso, cur.seccion, cur.modalidad);
        }


        public void eliminarCurso(CursosE cur)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarcurso", cur.id_curso);
        }
        public int contarCursos()
        {
            return (int)SqlHelper.ExecuteScalar(con, "contarCurso");
        }


        public int contarSecciones()
        {
            return (int)SqlHelper.ExecuteScalar(con, "contarSecciones");
        }


        public DataSet obtenerModalidades()
        {
            return SqlHelper.ExecuteDataset(con, "obtenerModalidades");
        }
    }
}
