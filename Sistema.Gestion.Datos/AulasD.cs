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
    public class AulasD:cnx
    {
        public DataSet mostraraulas()
        {
            return SqlHelper.ExecuteDataset(con, "mostraraulas");
        }


        public DataSet buscarAula(AulasE aula)
        {
            return SqlHelper.ExecuteDataset(con, "sp_buscar_aula", aula.id_aula);
        }


        public void insertarAula(AulasE aula)
        {
            SqlHelper.ExecuteNonQuery(con, "insertaraula", aula.nombre_aula, aula.capacidad
            );
        }


        public void actualizarAula(AulasE aula)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizaraula", aula.id_aula, aula.nombre_aula, aula.capacidad);
        }


        public void eliminarAula(AulasE aula)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminaraula", aula.id_aula);
        }
    }
}
