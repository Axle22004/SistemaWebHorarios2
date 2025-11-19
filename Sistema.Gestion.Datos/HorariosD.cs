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
    public class HorariosD:cnx
    {
        public DataSet mostrarHorarios()
        {
            return SqlHelper.ExecuteDataset(con, "mostrarhorarios");
        }


        public DataSet buscarHorario(HorariosE hor)
        {
            return SqlHelper.ExecuteDataset(con, "buscarhorario", hor.id_horario);
        }


        public void insertarHorario(HorariosE hor)
        {
            SqlHelper.ExecuteNonQuery(con, "insertarhorario",
                hor.id_profesor,
                hor.id_curso,
                hor.id_aula,
                hor.id_periodo,
                hor.dia_semana,
                hor.hora_inicio,
                hor.hora_fin
            );
        }


        public void actualizarHorario(HorariosE hor)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarhorario",
                hor.id_horario,
                hor.id_profesor,
                hor.id_curso,
                hor.id_aula,
                hor.id_periodo,
                hor.dia_semana,
                hor.hora_inicio,
                hor.hora_fin
            );
        }


        public void eliminarHorario(HorariosE hor)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarhorario", hor.id_horario);
        }
    }
}
