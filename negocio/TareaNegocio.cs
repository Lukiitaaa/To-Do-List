using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using dominio;
using System.Web;

namespace negocio
{
    public class TareaNegocio
    {
        public List <Tarea> listarTareas = new List <Tarea> ();

        int contadorId = 1;




        public List<Tarea> ObtenerTareas()
        {
            return listarTareas;
        } 


        public void AgregarTarea(string nombre,string descripcion)
        {
            List<Tarea> tareas = (List<Tarea>)HttpContext.Current.Session["Tareas"];

            if (tareas == null)
                tareas = new List<Tarea>();

            int contadorId = HttpContext.Current.Session["contadorId"] != null
            ? (int)HttpContext.Current.Session["contadorId"]
            : 1;

            Tarea nuevaTarea = new Tarea
            {
                Id = contadorId,
                Nombre = nombre,
                Descripcion = descripcion,
                Completada = false
            };

            tareas.Add(nuevaTarea);

            HttpContext.Current.Session["Tareas"] = tareas;
            HttpContext.Current.Session["contadorId"] = contadorId + 1;




        }

        public void EliminarTarea(int id)
        {
          Tarea tarea = listarTareas.FirstOrDefault(t  => t.Id == id);
            if (tarea != null)
            {
                listarTareas.Remove(tarea);
            }
        }

        public void CompletarTareas(int id)
        {
          Tarea tarea = listarTareas.FirstOrDefault(t => t.Id == id);
           if (tarea != null)
           {
                tarea.Completada = true;
           }

        }

        public int ObtenerNuevoId()
        {
            return contadorId++;
        }


    }
}
