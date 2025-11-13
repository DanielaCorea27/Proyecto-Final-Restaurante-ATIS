<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!doctype html>
<html lang="es">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Carrito — Restaurante</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
    integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
  <link rel="stylesheet" href="<%= request.getContextPath()%>/css/order.css">
</head>
<body>
  <style>
    html {
      overflow-y: scroll;
    }
  </style>
  
  <script>
    const contextPath = '<%= request.getContextPath()%>';
  </script>
  
  <!-- PLACEHOLDER PARA LA NAVBAR -->
  <div id="navbar-placeholder"></div>
  
  <header class="site-header">
    <div class="container nav">
      <a href="../index.jsp" class="brand">
        <span class="brand-name">Restaurante</span>
      </a>
      <nav class="menu" id="menu">
        <a href="../index.jsp">Menú</a>
        <a href="<%= request.getContextPath()%>/vistas/order.jsp">Hacer pedido</a>
        <a class="active" href="<%= request.getContextPath()%>/vistas/carrito.jsp">Carrito</a>
      </nav>
      <div class="cta">
        <a class="btn" href="<%= request.getContextPath()%>/vistas/order.jsp">Seguir comprando</a>
        <a class="btn primary" href="carrito.jsp">
          Carrito 
          <span id="cart-count"
            style="display:none;margin-left:8px;background:#fff;color:#6B0F1A;padding:4px 8px;border-radius:999px;font-weight:700;">0</span>
        </a>
      </div>
      <button class="hamb" aria-label="Abrir menú" id="hamb">☰</button>
    </div>
  </header>
  
  <main class="section">
    <div class="container">
      <h1>Tu carrito</h1>
      <div id="cart-items" class="cart-items empty"></div>
      <div class="totals">
        <div><span>Subtotal</span> <span id="subtotal">$0.00</span></div>
        <div class="delivery-fee"><span>Envío</span> <span id="delivery">$0.00</span></div>
        <div><strong>Total</strong> <strong id="total">$0.00</strong></div>
      </div>
      <div class="actions">
        <button id="clear-cart" class="btn">Vaciar carrito</button>
        <button id="pay-cart" class="btn primary">Pagar ahora</button>
      </div>
    </div>
  </main>
  
  <!-- PLACEHOLDER PARA LA FOOTER -->
  <div id="footer-placeholder"></div>
  
  <!-- SCRIPTS -->
  <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
    crossorigin="anonymous"></script>
  
  <script src="<%= request.getContextPath()%>/js/footer.js"></script>
  <script src="<%= request.getContextPath()%>/js/navbar-loader.js" defer></script>
  <!-- IMPORTANTE: order.js primero (contiene las funciones) -->
  <script src="<%= request.getContextPath()%>/js/order.js"></script>
  <!-- carrito.js después (inicializa el carrito) -->
  <script src="<%= request.getContextPath()%>/js/carrito.js"></script>
</body>
</html>