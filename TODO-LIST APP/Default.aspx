<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TODO_LIST_APP._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

 <style>
   body {
    background-color: #1a2a44; 
    color: #ecf0f1; 
   }
    .card {
       
    border-radius: 12px; 
    overflow: hidden;
    transition: all 0.3s ease-in-out;
    box-shadow: 4px 6px 15px rgba(0, 0, 0, 0.2); 
    background: #e0e0e0; 
    display: flex;
    flex-direction: column;
    border: 2px solid black; 
   }

   .card:hover {
       transform: translateY(-5px) scale(1.03);
       box-shadow: 4px 8px 20px rgba(0, 0, 0, 0.2);
   }

   .card-header {
       background-color: #3498db;
       color: white;
       padding: 12px;
       text-align: center;
       font-weight: bold;
       font-size: 18px;
       margin: 0;
       width: 100%;
   }

   .card-body {
       flex-grow: 1;
       padding: 15px;
           border-radius: 8px; 

   }

   .tarea-completada {
       background: linear-gradient(135deg, #b6e1c2, #9ac89f) !important;
       opacity: 0.9;
       color: #2f4f4f;
       transition: opacity 0.3s ease-in-out, transform 0.3s ease-in-out;
   }

   .tarea-completada:hover {
       opacity: 1;
       transform: translateY(-5px) scale(1.03);
   }

   .tarea-completada .card-title,
   .tarea-completada .card-text,
   .tarea-completada .btn-sm {
       color: #2f4f4f !important; 
   }

   @media (max-width: 768px) {
       .card {
           margin: 0 auto;
           width: 90%; 
       }
   }

   @media (max-width: 576px) {
       .card {
           width: 100%;
       }
   }

  .text-success, .text-danger {
    font-weight: bold;
    font-size: 20px; 
    text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.3); 
    display: inline-block;
    padding: 6px 12px;
    border-radius: 8px;
  }

   .descripcion-container {
       background-color: #f8f9fa;
       padding: 10px;
       border-radius: 8px;
       margin-top: 8px; 
       font-size: 16px;
       color: #495057; 
   }
   .modal-content {
       background-color: #f1f1f1; 
       color: #212529; 
       border-radius: 10px; 
   }
   
   .modal-header {
       background-color: #ffcccc;
       color: #721c24;
       font-weight: bold;
       border-top-left-radius: 10px;
       border-top-right-radius: 10px;
   }
   
   .modal-body {
       background-color: #f8f9fa; 
       color: #212529;
       font-size: 16px;
       padding: 20px;
       border-radius: 8px;
   }
   
   .modal-footer {
       background-color: #f1f1f1; 
       border-bottom-left-radius: 10px;
       border-bottom-right-radius: 10px;
   }
   
   .form-wrapper {
       width: 100%;
       max-width: 500px;
       margin: 0 auto; 
       padding: 20px;
       display: flex;
       flex-direction: column;
       align-items: center;
       text-align: center;
   }
   
   .form-title-container {
       text-align: center;
       margin-bottom: 15px;
   }
   
   
   .form-title {
       font-size: 24px;
       font-weight: bold;
       color: #3498db;
       margin: 0;
   }
   
   
   .title-underline {
       width: 60px;
       height: 4px;
       background-color: #3498db;
       margin: 6px auto 0;
       border-radius: 4px;
   }
   
   
   .input-custom {
       border-radius: 8px;
       border: 1px solid #ced4da;
       padding: 10px;
       width: 100%;
       transition: all 0.3s ease-in-out;
       background-color: #f8f9fa;
       color: #333;
   }
   
   
   .input-custom:focus {
       border-color: #3498db;
       box-shadow: 0 0 8px rgba(52, 152, 219, 0.4);
   }
   
   
   .btn-add-task {
       width: 100%;
       padding: 12px;
       font-size: 16px;
       font-weight: bold;
       border-radius: 8px;
       background: #3498db;
       color: white;
       border: none;
       transition: background 0.3s ease-in-out, transform 0.2s ease-in-out;
   }
   
   
   .btn-add-task:hover {
       background: #217dbb;
       transform: scale(1.05);
   }
   
   
   .form-label {
       font-weight: bold;
       color: #ddd;
   }
   .task-counter-container {
       position: absolute;
       top: 20px;
       right: 30px;
       font-size: 18px;
       color: #ffffff; 
   }
   
   .task-icon {
       font-size: 24px;
       color: #f1c40f; 
   }
   
   .form-title {
       margin-top: 50px;
   }
   
   .input-custom {
       width: 100%; 
       max-width: 600px; 
       padding: 12px;
       font-size: 16px;
   }
   .contador-wrapper {
     position: absolute;
     top: 15px;
     right: 20px;
   }

   .contador-tareas {
       font-size: 14px;
       font-weight: bold;
       color: #fff;
       background: #3498db;
       padding: 5px 15px;
       border-radius: 5px;
       box-shadow: 1px 1px 5px rgba(0, 0, 0, 0.1);
       display: inline-block;
   }


  </style>

    <asp:UpdatePanel ID="UpdatePanelTareas" runat="server" UpdateMode="Conditional">
    <ContentTemplate>

        <main class="container mt-4">

            <!-- formulario -->
            <div class="form-title-container">
                <h4 class="form-title">📌 Agregar Nueva Tarea</h4>
            </div>            
            <div class="form-wrapper">

                <div class="mb-3">
                    <label for="txtNombreTarea" class="form-label"><strong>Nombre de la Tarea</strong></label>
                    <asp:TextBox ID="txtNombreTarea" runat="server" CssClass="form-control input-custom"
                        Placeholder="Nombre de la tarea...."></asp:TextBox>

                </div>

                <div class="mb-3">
                    <label for="txtDescripcion" class="form-label"><strong>Descripción (Opcional)</strong></label>
                    <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control input-custom"
                        TextMode="MultiLine" Rows="3" Placeholder="Descripción de la tarea..."></asp:TextBox>
                </div>

                <asp:Button ID="btnAgregar" runat="server" onclick="btnAgregar_Click" CssClass="btn btn-add-task"
                    Text="➕ Agregar Tarea" />
                    <!-- Mensaje de error -->
                    <asp:Label ID="lblError" runat="server" CssClass="text-danger mt-2 d-block" Visible="false"></asp:Label>
            </div>

           <!-- contador total de tareas -->
           <div class="contador-wrapper">
                <asp:Label ID="lblContadorTareas" runat="server" CssClass="contador-tareas"></asp:Label>
           </div>




            <asp:HiddenField ID="hiddenTareaId" runat="server" />

        
            <!-- listado -->
            <div class="container">
                <asp:Repeater ID="rptTareas" runat="server" OnItemCommand="rptTareas_ItemCommand">
                    <HeaderTemplate>
                        <div class="row">
                    </HeaderTemplate>

                    <ItemTemplate>
                        <div class="col-lg-4 col-md-6 col-sm-12 mb-3">
                            <div class='card <%# Convert.ToBoolean(Eval("Completada")) ? "tarea-completada" : "" %>'>
                                
                                <div class="card-header">
                                    <%# Eval("Nombre") %>
                                </div>

                                <div class="card-body">
                                    <p class="descripcion-container">
                                        <%# string.IsNullOrEmpty(Eval("Descripcion").ToString()) ? "Sin descripción" : Eval("Descripcion") %>
                                    </p>

                                    <p class="card-text text-center">
                                        <span class='<%# Convert.ToBoolean(Eval("Completada")) ? "text-success estado-resaltado" : "text-danger estado-resaltado" %>'>
                                            <%# Convert.ToBoolean(Eval("Completada")) ? "✔ Completada" : "⏳ Pendiente" %>
                                        </span>
                                    </p>

                                    <!-- boton completar -->
                                    <asp:Button ID="btnCompletar" runat="server"
                                        CommandName="Completar" CommandArgument='<%# Eval("Id") %>'
                                        Text='<%# Convert.ToBoolean(Eval("Completada")) ? "❌ Marcar como Pendiente" : "✔ Marcar como Completada" %>'
                                        CssClass='<%# Convert.ToBoolean(Eval("Completada")) ? "btn btn-warning btn-sm" : "btn btn-success btn-sm" %>' />

                                    <!-- boton eliminar -->
                                    <asp:Button ID="btnEliminar" runat="server" CssClass="btn btn-danger btn-sm"
                                        Text="🗑 Eliminar"
                                        OnClientClick='<%# "mostrarConfirmacion(\"" + Eval("Id") + "\", \"" + Eval("Nombre") + "\"); return false;" %>' />
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>

                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>
            </div>

        </main>

    </ContentTemplate>

    <Triggers>
        <asp:AsyncPostBackTrigger ControlID="btnAgregar" EventName="Click" />
        <asp:AsyncPostBackTrigger ControlID="btnConfirmarEliminar" EventName="Click" />
    </Triggers>

</asp:UpdatePanel>


            <!-- confirmacion de eliminar -->
        <div class="modal fade" id="confirmacionModal" tabindex="-1" aria-labelledby="confirmacionModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="confirmacionModalLabel">Confirmar eliminación</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
                    </div>
                    <div class="modal-body">
                        ¿Estás seguro de que quieres eliminar la tarea "<strong id="tareaNombre"></strong>"?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <asp:Button ID="btnConfirmarEliminar" runat="server" CssClass="btn btn-danger"
                            Text="Eliminar" OnClick="btnConfirmarEliminar_Click" />
                    </div>
                </div>
            </div>
        </div>

 <script>
     function mostrarConfirmacion(id, nombre) {
         document.getElementById("<%= hiddenTareaId.ClientID %>").value = id;
         document.getElementById("tareaNombre").textContent = nombre; 
         $("#confirmacionModal").modal("show");
     }

     document.addEventListener("DOMContentLoaded", function () {
         var modal = document.getElementById("confirmacionModal");

         modal.addEventListener("hidden.bs.modal", function () {
             document.body.style.overflow = "auto"; 
         });

         modal.addEventListener("show.bs.modal", function () {
             document.body.style.overflow = "hidden"; 
         });
     });
 </script>





</asp:Content>
