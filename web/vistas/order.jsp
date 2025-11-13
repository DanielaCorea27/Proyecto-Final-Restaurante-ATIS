<%-- 
    Document   : order
    Created on : 11-04-2025, 06:22:13 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="es">

<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Hacer pedido en línea — Restaurante</title>

  <!-- ========== BOOTSTRAP CSS ========== -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">

  <!-- ========== CSS PERSONALIZADO ========== -->
  <link rel="stylesheet" href="<%= request.getContextPath()%>/css/order.css">
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

</head>

<body>
  <style>
    html {
      overflow-y: scroll;
    }
  </style>
  <!-- ========== NAVBAR ========== -->
  <div id="navbar-placeholder"></div>

  <!-- ========== HEADER ========== -->
  <header class="site-header">
    <div class="container nav">
      <a href="<%= request.getContextPath()%>index.jsp" class="brand">
        <span class="brand-name">Restaurante</span>
      </a>
      <nav class="menu" id="menu">
        <a href="../index.jsp">Menu</a>
        <a href="#reservas">Historial</a>
        <a class="active" href="<%= request.getContextPath()%>/vistas/order.jsp">Hacer pedido</a>
      </nav>
      <div class="cta">
        <a class="btn primary" href="carrito.jsp">
          Ver carrito
          <span id="cart-count"
            style="display:none; margin-left:8px; background:#fff; color:#6B0F1A; padding:4px 8px; border-radius:999px; font-weight:700;">0</span>
        </a>
      </div>
      <button class="hamb" aria-label="Abrir menú" id="hamb">☰</button>
    </div>
  </header>

  <!-- ========== CONTENIDO PRINCIPAL ========== -->
  <main>
    <section class="section">
      <div class="container">
        <div class="section-title">
          <h1>Hacer pedido en línea</h1>
        </div>

        <form id="order-form" class="order-grid" novalidate>

          <!-- Panel Método de Entrega -->
          <div class="panel">
            <h2 class="subtitle">Método de entrega</h2>
            <div class="methods">
              <label class="method">
                <input type="radio" name="method" value="delivery" checked>
                <span>A domicilio</span>
              </label>
              <label class="method">
                <input type="radio" name="method" value="pickup">
                <span>Para recoger</span>
              </label>
            </div>

            <div class="fields">
              <label>Nombre
                <input type="text" name="name" placeholder="Tu nombre" required>
              </label>

              <label>Teléfono
                <input type="tel" name="phone" placeholder="+503 ..." required>
              </label>

              <div class="delivery-only">
                <label>Dirección
                  <input type="text" name="address" placeholder="Calle, #, colonia" required>
                </label>

                <label>Referencia (opcional)
                  <input type="text" name="ref" placeholder="Frente a parque, portón negro...">
                </label>
              </div>

              <div class="pickup-only" hidden>
                <label>Hora de recogida
                  <input type="time" name="pickup_time">
                </label>
              </div>

              <label>Notas (opcional)
                <textarea name="notes" rows="3" placeholder="Sin cebolla, extra salsa..."></textarea>
              </label>
            </div>
          </div>

          <!-- Panel Menú -->
          <div class="panel">
            <h2 class="subtitle">Elige del menú</h2>
            <div class="filters">
              <input id="search" type="search" placeholder="Buscar plato...">
              <select id="category">
                <option value="all">Todas las categorías</option>
                <option value="entradas">Entradas</option>
                <option value="platos">Platos fuertes</option>
                <option value="bebidas">Bebidas</option>
                <option value="postres">Postres</option>
              </select>
            </div>

            <div id="menu-list" class="menu-grid" aria-live="polite"></div>
          </div>
        </form>
      </div>
    </section>

    <!-- ========== HISTORIAL DE PEDIDOS ========== -->
    <section class="section" id="reservas">
      <div class="container">
        <div class="section-title">
          <h1>Historial de pedidos</h1>
        </div>
        <div id="order-history"></div>
      </div>
    </section>
  </main>

  <!-- ========== FOOTER ========== -->
  <div id="footer-placeholder"></div>

  <!-- ========== BOOTSTRAP JS ========== -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>

  <!-- ========== SWEETALERT ========== -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

  <script>
                        const contextPath = '<%= request.getContextPath()%>';
        </script>
  <!-- ========== SCRIPTS PERSONALIZADOS ========== -->
  <script src="<%= request.getContextPath()%>/js/footer.js"></script>
  <script src="<%= request.getContextPath()%>/js/navbar-loader.js" defer></script>
  <script src="<%= request.getContextPath()%>/js/order.js"></script>
</body>

</html>
