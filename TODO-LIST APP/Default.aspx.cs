using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using dominio;
using negocio;

namespace TODO_LIST_APP
{
    public partial class _Default : Page
    {

        private TareaNegocio negocio = new TareaNegocio();


        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["Tareas"] == null)
                    Session["Tareas"] = new List<Tarea>();
                    CargarTareas();


            }

        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(txtNombreTarea.Text))
                {
                    lblError.Text = "El nombre de la tarea no puede estar vacio";
                    lblError.Visible = true;
                    return;
                }

                negocio.AgregarTarea(txtNombreTarea.Text, txtDescripcion.Text);

                CargarTareas();

                txtNombreTarea.Text = "";
                txtDescripcion.Text = "";
                lblError.Visible = false;

            }
            catch (Exception ex)
            {

                throw new Exception ("Error al agregar tarea", ex);
            }
            


        }



        private void CargarTareas()
        {
            if (Session["Tareas"] != null)
            {
                List<Tarea> tareas = (List<Tarea>)Session["Tareas"];
                tareas = tareas.OrderBy(t => t.Completada).ToList();




                rptTareas.DataSource = tareas;
                rptTareas.DataBind();

                lblContadorTareas.Text = "Total de tareas: " + tareas.Count;
            }
            else
            {
                lblContadorTareas.Text = "Total de tareas: 0";
            }
        }

        protected void rptTareas_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            try
            {
                if (Session["Tareas"] == null)
                    Session["Tareas"] = new List<Tarea>();

                List<Tarea> tareas = (List<Tarea>)Session["Tareas"];

                int tareaId = int.Parse(e.CommandArgument.ToString());
                Tarea tareaSeleccionada = tareas.FirstOrDefault(t => t.Id == tareaId);

                if (!int.TryParse(e.CommandArgument.ToString(), out tareaId))
                {
                    lblError.Text = "Error con ID";
                    lblError.Visible = true;
                    return;
                }

                Tarea tarea = tareas.FirstOrDefault(t => t.Id == tareaId);

                if (tarea != null)
                {
                    if (e.CommandName == "Completar")
                    {
                        tareaSeleccionada.Completada = !tareaSeleccionada.Completada;
                        CargarTareas();
                    }
                    if (e.CommandName == "Eliminar")
                    {
                        if (int.TryParse(e.CommandArgument.ToString(), out tareaId))
                        {
                            Response.Write("<script>console.log('ID a eliminar: " + tareaId + "');</script>");
                            tareas.RemoveAll(t => t.Id == tareaId);
                            Session["Tareas"] = tareas;
                            CargarTareas();
                        }
                    }

                    Session["Tareas"] = tareas;
                    CargarTareas();
                }
                else
                {
                    lblError.Text = "No se encontro la tarea";
                    lblError.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "Error inesperado: " + ex.Message;
                lblError.Visible = true;
            }

        }
        protected void btnConfirmarEliminar_Click(object sender, EventArgs e)
        {
            if (Session["Tareas"] != null)
            {
                List<Tarea> tareas = (List<Tarea>)Session["Tareas"];
                int tareaId;

                if (int.TryParse(hiddenTareaId.Value, out tareaId))
                {
                    tareas.RemoveAll(t => t.Id == tareaId);
                    Session["Tareas"] = tareas; 
                    CargarTareas(); 
                    ScriptManager.RegisterStartupScript(this, GetType(), "cerrarModal","$('.modal-backdrop').remove(); $('body').removeClass('modal-open'); $('#confirmacionModal').modal('hide');", true);
                }
            }
        }


    }
}