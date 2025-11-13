<%-- 
    Document   : index
    Created on : 11-04-2025, 04:59:21 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String usuario = (String) session.getAttribute("usuario");
%>
<!doctype html>
<html lang="es">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Restaurante — Inicio</title>
  <meta name="description" content="Inicio del restaurante">

  <!-- ========== FUENTES ========== -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">

  <!-- ========== BOOTSTRAP CSS ========== -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

  <!-- ========== AOS CSS ========== -->
  <link href="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.css" rel="stylesheet">

  <!-- ========== CSS PERSONALIZADO ========== -->
  <link rel="stylesheet" href="css/home.css">

</head>

<body>
  <!-- ========== BARRA DE NAVEGACIÓN ========== -->
  <div id="navbar-placeholder"></div>

  <!-- ========== CONTENIDO PRINCIPAL ========== -->
  <main>

    <!-- SECCIÓN HERO -->
    <section class="hero">
      <div class="container hero-grid">
        <div style="display: flex; flex-direction: column; gap: 1rem;">

          <div class="container text-center mt-5">
        
    </div>

          <h1 style="font-size: 3rem; font-weight: 800; color: #333; margin: 0;">
            Sabores que cuentan historias
          </h1>

          <p class="lead" style="font-size: 1.2rem; color: #555;">
            Bienvenidos a nuestro espacio culinario donde la tradición se encuentra con la creatividad.
          </p>

          <div class="badges" style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
            <span class="pill">Reserva online</span>
            <span class="pill">Retiro en tienda</span>
            <span class="pill">Veggie friendly</span>
          </div>

          <div class="actions" style="margin-top: 1.5rem;">
            <a class="pill" href="vistas/menu.jsp"
              style="background: #ffd9c2; color: #6B0F1A; font-weight: bold; padding: 0.8rem 1.5rem; border-radius: 50px; transition: transform 0.3s;">
              Ver carta
            </a>
          </div>
        </div>

        <div class="hero-card" style="text-align: center;">
          <img src="https://images.unsplash.com/photo-1550547660-d9450f859349?q=80&w=1200&auto=format&fit=crop"
            alt="Plato destacado" style="width: 100%; border-radius: 1rem; box-shadow: 0 10px 25px rgba(0,0,0,0.2);">
        </div>
      </div>
    </section>

    <!-- DESTACADOS DE LA CASA -->
    <section id="carta" class="section">
      <div class="container">
        <div class="section-title">
          <h2>Destacados de la casa</h2>
          <a class="btn" href="vistas/menu.jsp">Ver todo</a>
        </div>

        <div class="grid cards">
          <!-- Card 1 -->
          <article class="card">
            <img src="https://images.unsplash.com/photo-1544025162-d76694265947?q=80&w=1200&auto=format&fit=crop"
              alt="Plato 1">
            <div class="content">
              <div class="row">
                <h3>Ravioli de ricotta</h3>
                <span class="price">$9.99</span>
              </div>
              <p class="muted">Mantequilla avellanada, salvia y parmesano.</p>
              <div class="tags">
                <span class="pill">Vegetariano</span>
                <span class="pill">Hecho en casa</span>
              </div>
            </div>
          </article>

          <!-- Card 2 -->
          <article class="card">
            <img
              src="https://i.pinimg.com/1200x/76/cd/6d/76cd6d40a91f0d9bd844b84f2b2cd58d.jpg" alt="Plato 2">
            <div class="content">
              <div class="row">
                <h3>Hamburguesa ahumada</h3>
                <span class="price">$8.50</span>
              </div>
              <p class="muted">Cheddar, cebolla caramelizada, salsa de la casa.</p>
              <div class="tags">
                <span class="pill">Clásico</span>
                <span class="pill">Popular</span>
              </div>
            </div>
          </article>

          <!-- Card 3 -->
          <article class="card">
            <img
              src="https://i.pinimg.com/1200x/8b/40/11/8b4011235c09538b070bba6e05d23f03.jpg" alt="Plato 3">
            <div class="content">
              <div class="row">
                <h3>Tazón poké</h3>
                <span class="price">$10.90</span>
              </div>
              <p class="muted">Atún fresco, arroz jazmín, mango y sésamo.</p>
              <div class="tags">
                <span class="pill">Fresco</span>
                <span class="pill">Sin gluten</span>
              </div>
            </div>
          </article>
        </div>
      </div>
    </section>

    <!-- NOSOTROS -->
    <section id="nosotros" class="section">
      <div class="container about">
        <div class="panel">
          <h2>Nuestra historia</h2>
          <p>Proyecto familiar que rescata sabores locales con técnicas contemporáneas.</p>
        </div>
      </div>
    </section>

<!-- COMENTARIOS -->
<section class="section">
  <div class="container">
    <div class="section-title d-flex justify-content-between align-items-center">
      <h2>Comentarios</h2>
      <button class="btn btn-primary" id="btnNuevoComentario" style="background-color: #31081F; border: 2px solid #31081F;">Nuevo comentario</button>
    </div>

    <!-- FORMULARIO DE COMENTARIO -->
    <form id="formComentario" class="mb-4" style="display: none;">
      <div class="row g-2">
        <div class="col-md-6">
          <input type="text" id="nombre" class="form-control" placeholder="Tu nombre" required>
        </div>
        <div class="col-md-6">
          <input type="text" id="comentario" class="form-control" placeholder="Escribe tu comentario" required>
        </div>
        <div class="col-12 d-flex gap-2 mt-2">
          <button type="submit" class="btn btn-success" style="background-color: #6B0F1A; border: 2px solid #6B0F1A;" >Guardar</button>
          <button type="button" id="btnCancelar" class="btn btn-secondary">Cancelar</button>
        </div>
      </div>
    </form>

    <!-- CONTENEDOR DE COMENTARIOS -->
    <div id="listaComentarios" class="grid testimonials"></div>
  </div>
</section>
<!-- Modal de confirmación -->
<div id="modalConfirmacion" class="modal">
  <div class="modal-content">
    <p>¿Estás seguro de que deseas eliminar este comentario?</p>
    <div class="modal-buttons">
      <button id="btnConfirmar" class="btn btn-danger">Sí, eliminar</button>
      <button id="btnCerrar" class="btn btn-secondary">Cancelar</button>
    </div>
  </div>
</div>

<!-- Modal de ÉXITO -->
<div id="modalExito" class="modal">
  <div class="modal-content">
    <h5 style="color: #28a745; margin-bottom: 1rem;">✓ Éxito</h5>
    <p id="mensajeExito">Operación realizada correctamente</p>
    <div class="modal-buttons">
      <button id="btnCerrarExito" class="btn btn-success" style="background-color: #6B0F1A; border: 2px solid #6B0F1A;">Aceptar</button>
    </div>
  </div>
</div>

<!-- Modal de ERROR -->
<div id="modalError" class="modal">
  <div class="modal-content">
    <h5 style="color: #dc3545; margin-bottom: 1rem;">✗ Error</h5>
    <p id="mensajeError">Ha ocurrido un error</p>
    <div class="modal-buttons">
      <button id="btnCerrarError" class="btn btn-danger">Cerrar</button>
    </div>
  </div>
</div>


  <!-- ========== FOOTER ========== -->
  <div id="footer-placeholder"></div>

  <!-- ========== BOOTSTRAP JS ========== -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>

  <!-- ========== AOS JS ========== -->
  <script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script>

  <!-- ========== SCRIPTS PERSONALIZADOS ========== -->
  <script src="js/footer_1.js"></script>
  <script src="js/home.js"></script>
  <script src="js/navbar-loader_1.js" defer></script>

  
</body>

</html>