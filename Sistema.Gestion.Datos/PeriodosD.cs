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
    public class PeriodosD:cnx
    {

        public DataSet mostrarPeriodos()
        {
            return SqlHelper.ExecuteDataset(con, "mostrarperiodos");
        }


        public DataSet buscarPeriodo(PeriodosE per)
        {
            return SqlHelper.ExecuteDataset(con, "buscarperiodo", per.id_periodo);
        }


        public void insertarPeriodo(PeriodosE per)
        {
            SqlHelper.ExecuteNonQuery(con, "insertarperiodo", per.nombre_periodo, per.fecha_inicio, per.fecha_fin, per. estado);
        }


        public void actualizarPeriodo(PeriodosE per)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarperiodo", per.id_periodo, per.nombre_periodo, per.fecha_inicio, per.fecha_fin, per. estado);
        }


        public void eliminarPeriodo(PeriodosE per)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarperiodo", per.id_periodo);
        }
    }
}
