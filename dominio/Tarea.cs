using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace dominio
{
    public class Tarea
    {
        public int Id { get; set; }
        public string Nombre { get; set; }
        public bool Completada { get; set; }
        public string Descripcion { get; set; }
    }
}
