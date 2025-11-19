using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sistema.Gestion.Entidad
{
    public class HorariosE
    {
        public int id_horario { get; set; }
        public int id_profesor { get; set; }
        public int id_curso { get; set; }
        public int id_aula { get; set; }
        public int id_periodo { get; set; }
        public string dia_semana { get; set; }
        public string hora_inicio { get; set; }
        public string hora_fin { get; set; }
        public object Dia { get; set; }
    }
}
