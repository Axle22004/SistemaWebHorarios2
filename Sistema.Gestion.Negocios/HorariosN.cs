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
    public class HorariosN
    {
        HorariosD horariosd = new HorariosD();
        HorariosE horariose = new HorariosE();

        public DataSet mostrarHorarios()
        {
            return horariosd.mostrarHorarios();
        }

        public DataSet buscarHorario(HorariosE hor)
        {
            return horariosd.buscarHorario(hor);
        }

        public void insertarHorario(HorariosE hor)
        {
            horariosd.insertarHorario(hor);
        }

        public void actualizarHorario(HorariosE hor)
        {
            horariosd.actualizarHorario(hor);
        }

        public void eliminarHorario(HorariosE hor)
        {
            horariosd.eliminarHorario(hor);
        }
    }
}
