<%-- 
    Document   : reservaciones
    Created on : 11-04-2025, 06:28:57 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Restaurante - Reservaciones</title>

  <!-- ========== BOOTSTRAP CSS ========== -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <!-- ========== BOOTSTRAP ICONS ========== -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

  <!-- ========== CSS PERSONALIZADO ========== -->
  <link rel="stylesheet" href="<%= request.getContextPath()%>/css/style.css">
  <link rel="stylesheet" href="<%= request.getContextPath()%>/css/reservaciones.css">
</head>

<body>
  <style>
    html {
      overflow-y: scroll;
    }
  </style>
  <!-- ========== NAVBAR ========== -->
  <div id="navbar-placeholder"></div>

  <!-- ========== FORMULARIO DE RESERVACIÓN ========== -->
  <div class="container mt-5 pt-5">
    <div class="card shadow p-4">
      <h2 class="text-center mb-4 titulo-seccion">Reservaciones en Línea</h2>

      <form id="formReservacion">
        <!-- Datos del cliente -->
        <div class="row mb-3">
          <div class="col-md-6">
            <label class="form-label">Nombre Completo</label>
            <input type="text" id="nombre" class="form-control" placeholder="Juan Pérez" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Correo Electrónico</label>
            <input type="email" id="correo" class="form-control" placeholder="correo@ejemplo.com" required>
          </div>
        </div>

        <div class="row mb-3">
          <div class="col-md-6">
            <label class="form-label">Teléfono</label>
            <input type="tel" id="telefono" class="form-control" placeholder="+503 7777-8888" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Número de Personas</label>
            <input type="number" id="personas" class="form-control" min="1" max="20" required>
          </div>
        </div>

        <!-- Fecha y hora -->
        <div class="row mb-3">
          <div class="col-md-6">
            <label class="form-label">Fecha de la Reserva</label>
            <input type="date" id="fecha" class="form-control" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Hora</label>
            <input type="time" id="hora" class="form-control" required>
          </div>
        </div>

        <!-- Detalles de pago -->
        <h4 class="mt-4 titulo-seccion">Detalles de Pago</h4>
        <div class="row mb-3">
          <div class="col-md-6">
            <label class="form-label">Número de Tarjeta</label>
            <input type="text" id="tarjeta" class="form-control" placeholder="XXXX XXXX XXXX XXXX" maxlength="19"
              required>
          </div>
          <div class="col-md-3">
            <label class="form-label">Fecha de Expiración</label>
            <input type="month" id="expiracion" class="form-control" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">CVV</label>
            <input type="text" id="cvv" class="form-control" maxlength="3" placeholder="123" required>
          </div>
        </div>

        <!-- Botón -->
        <div class="text-center">
          <button type="submit" class="btn-custom">Confirmar Reservación</button>
        </div>
      </form>
    </div>
  </div>

  <!-- ========== TABLA DE RESERVACIONES ========== -->
  <div class="container mt-4">
    <div class="card shadow p-4">
      <h3 class="text-center mb-3 titulo-seccion">Reservaciones Realizadas</h3>
      <table class="table table-bordered table-striped">
        <thead class="table-dark">
          <tr>
            <th>Nombre</th>
            <th>Correo</th>
            <th>Teléfono</th>
            <th>Personas</th>
            <th>Fecha</th>
            <th>Hora</th>
            <th>Acciones</th> 
          </tr>
        </thead>

        <tbody id="tablaReservaciones">
          <!-- Se cargan las reservaciones -->
        </tbody>
      </table>
    </div>
  </div>

  <!-- ========== FOOTER ========== -->
  <div id="footer-placeholder"></div>
  
  <!-- ========== MODAL ÉXITO ========== -->
<div class="modal fade" id="modalExito" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-success">
      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">Éxito</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body" id="mensajeExito"></div>
    </div>
  </div>
</div>

<!-- ========== MODAL CONFIRMACIÓN ELIMINAR ========== -->
<div class="modal fade" id="modalEliminar" tabindex="-1">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-danger">
      <div class="modal-header bg-danger text-white">
        <h5 class="modal-title">Confirmar Eliminación</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <p>¿Estás seguro de que deseas eliminar esta reservación?</p>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button type="button" class="btn btn-danger" id="btnConfirmarEliminar">Eliminar</button>
      </div>
    </div>
  </div>
</div>

  <!-- ========== BOOTSTRAP JS ========== -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  
  <script>
                        const contextPath = '<%= request.getContextPath()%>';
        </script>

  <!-- ========== SCRIPTS PERSONALIZADOS ========== -->
  <script src="<%= request.getContextPath()%>/js/footer.js"></script>
  <script src="<%= request.getContextPath()%>/js/navbar-loader.js" defer></script>
  <script src="<%= request.getContextPath()%>/js/reservaciones.js"></script>

</body>

</html>
