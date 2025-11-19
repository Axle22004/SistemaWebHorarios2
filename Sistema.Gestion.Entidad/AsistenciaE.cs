using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Sistema.Gestion.Entidad
{
    public class AsistenciaE
    {
        public int id_asistencia { get; set; }
        public int id_profesor { get; set; }
        public string fecha { get; set; }
        public string estado { get; set; }
        public string observacion { get; set; }
    }
}
