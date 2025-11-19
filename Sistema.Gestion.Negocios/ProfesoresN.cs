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
    public class ProfesoresN
    {
        ProfesoresD profesord = new ProfesoresD();
        ProfesoresE profesore = new ProfesoresE();


        public DataSet mostrarprofesores()
        {
            return profesord.mostrarprofesores();
        }


        public DataSet buscarprofesor(ProfesoresE pro)
        {
            return profesord.buscarprofesor(pro);
        }


        public void insertarprofesor(ProfesoresE pro)
        {
            profesord.insertarprofesor(pro);
        }

        public void actualizarprofesor(ProfesoresE pro)
        {
            profesord.actualizarprofesor(pro);
        }


        public void eliminarprofesor(ProfesoresE pro)
        {
            profesord.eliminarprofesor(pro);
        }

        public int contarProfesores()
        {
            return profesord.contarProfesores();
        }

        public int contarEspecialidades()
        {
            return profesord.contarEspecialidades();
        }




        public DataSet buscarProfesorPorId(int id)
        {
            ProfesoresE pro = new ProfesoresE();
            pro.id_profesor = id;

            return profesord.buscarprofesor(pro);
        }

    }
}
