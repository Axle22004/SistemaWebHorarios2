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
    public class PeriodosN
    {
        PeriodosD periodod = new PeriodosD();
        PeriodosE periodoE = new PeriodosE();

        public DataSet mostrarPeriodos()
        {
            return periodod.mostrarPeriodos();
        }

        public DataSet buscarPeriodo(PeriodosE per)
        {
            return periodod.buscarPeriodo(per);
        }

        public void insertarPeriodo(PeriodosE per)
        {
            periodod.insertarPeriodo(per);
        }

        public void actualizarPeriodo(PeriodosE per)
        {
            periodod.actualizarPeriodo(per);
        }

        public void eliminarPeriodo(PeriodosE per)
        {
            periodod.eliminarPeriodo(per);
        }
    }
}
