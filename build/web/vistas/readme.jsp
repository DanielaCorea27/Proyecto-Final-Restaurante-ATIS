<%-- 
    Document   : readme
    Created on : 11-04-2025, 06:28:05 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>README — The Chef</title>

  <!-- ========== FUENTES ========== -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

  <!-- ========== BOOTSTRAP CSS ========== -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

  <!-- ========== CSS PERSONALIZADO ========== -->
  <link rel="stylesheet" href="<%= request.getContextPath()%>/css/readme.css">
</head>

<body>
  <style>
    html {
      overflow-y: scroll;
    }
  </style>
  <!-- ========== NAVBAR ========== -->
  <div id="navbar-placeholder"></div>

  <!-- ========== CONTENIDO PRINCIPAL ========== -->
  <main class="container">

    <!-- Descripción -->
    <section id="about" class="card">
      <h2>Descripción</h2>
      <p>
        Aplicación web para gestionar pedidos de un restaurante. Incluye menú con búsqueda,
        carrito de compras con cantidades, historial de pedidos y validación de datos del cliente antes
        de permitir agregar productos al carrito.
      </p>
    </section>

    <!-- Funcionalidades -->
    <section id="features" class="card">
      <h2>Funcionalidades</h2>
      <ul class="checklist">
        <li>Menú dinámico con búsqueda y categorías (<code>entradas</code>, <code>platos</code>, <code>bebidas</code>,
          <code>postres</code>).</li>
        <li>Carrito con incremento/decremento, subtotal y total (con costo de envío si aplica).</li>
        <li>Validación de formulario: no se puede agregar al carrito sin completar datos.</li>
        <li>Historial de pedidos en <code>localStorage</code>, mostrado en tabla ordenada.</li>
        <li>Simulación de pago y registro del pedido en historial.</li>
        <li>Notificaciones bonitas (SweetAlert2 o toasts personalizados).</li>
        <li>Diseño responsive con menú hamburguesa.</li>
      </ul>
    </section>

    <!-- Tecnologías -->
    <section id="tech" class="card">
      <h2>Tecnologías</h2>
      <div class="tags">
        <span>HTML5</span>
        <span>CSS3</span>
        <span>JavaScript</span>
        <span>LocalStorage</span>
        <span>SweetAlert2</span>
      </div>
    </section>

    <!-- Estructura del proyecto -->
    <section id="structure" class="card">
      <h2>Estructura del proyecto</h2>
      <pre class="codeblock"><code>Contribuciones del equipo

Edgar: Desarrollo de la página de pedidos (order.html), estructura del formulario y carrito.

Daniel: Implementación de la sección de reservaciones (reservas.html), con formulario de reservas.

Daniela: Creación de la página de login y maquetación del footer.

Gerardo: Desarrollo del menú (menu.html), con categorías y productos.

Josué: Desarrollo de la página principal (Home / index.html)</code></pre>
    </section>

    <!-- Instalación y uso -->
    <section id="usage" class="card">
      <h2>Instalación y uso</h2>
      <ol>
        <li>Descarga o clona el proyecto.</li>
        <li>Abre <code>index.html</code> o <code>order.html</code> en tu navegador.</li>
        <li>Completa el formulario, agrega productos y revisa el carrito.</li>
        <li>Finaliza el pago (simulado) y verifica el historial de pedidos.</li>
      </ol>
    </section>

    <!-- Mejoras futuras -->
    <section id="roadmap" class="card">
      <h2>Mejoras futuras</h2>
      <ul>
        <li>Integración con base de datos real y autenticación.</li>
        <li>Pasarela de pagos (Stripe / PayPal).</li>
        <li>Panel de administración (gestión de órdenes y menú).</li>
      </ul>
    </section>

    <!-- Botón volver arriba -->
    <a href="#top" id="back-to-top" class="back-to-top" aria-label="Volver arriba">↑</a>
  </main>

  <!-- ========== FOOTER ========== -->
  <footer class="site-footer">
    <div class="container">
      <strong>The Chef</strong> — Gracias por preferirnos.
    </div>
  </footer>

  <!-- ========== BOOTSTRAP JS ========== -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>

<!-- PLACEHOLDER PARA LA FOOTER -->
    <div id="footer-placeholder"></div>
    
    <script>
                        const contextPath = '<%= request.getContextPath()%>';
        </script>

    <!-- Script para filtros -->
    <script src="<%= request.getContextPath()%>/js/navbar-loader.js"></script>
    <script src="<%= request.getContextPath()%>/js/footer.js"></script>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
        integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

</body>

</html>