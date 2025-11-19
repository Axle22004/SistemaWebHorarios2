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
    public class AulasN
    {
        AulasD aulasd = new AulasD();
        AulasE aulase = new AulasE();

        public DataSet mostrarAulas()
        {
            return aulasd.mostraraulas();
        }

        public DataSet buscarAula(AulasE aula)
        {
            return aulasd.buscarAula(aula);
        }

        public void insertarAula(AulasE aula)
        {
            aulasd.insertarAula(aula);
        }

        public void actualizarAula(AulasE aula)
        {
            aulasd.actualizarAula(aula);
        }

        public void eliminarAula(AulasE aula)
        {
            aulasd.eliminarAula(aula);
        }
    }
}
