<%-- 
    Document   : navbar
    Created on : 11-04-2025, 06:21:38 PM
    Author     : danie
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String usuario = (String) session.getAttribute("usuario");
    String nombreUsuario = (String) session.getAttribute("nombreUsuario");
%>
<!-- MENU DE BARRA DE NAVEGACION -->
<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<!-- Estilos CSS -->
<link rel="stylesheet" href="<%= request.getContextPath()%>/css/login.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&display=swap"
    rel="stylesheet">

<nav class="navbar navbar-expand-lg navbar-custom fixed-top">
    <div class="container-fluid px-4">
        <!-- Logo a la izquierda -->
        <a class="navbar-brand" href="#">
            <i class="bi bi-cup-hot me-2"></i>The Chef
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <!-- Elementos principales centrados -->
            <ul class="navbar-nav mx-auto">
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/index.jsp"><i class="bi bi-house me-1"></i>INICIO</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/vistas/menu.jsp"><i class="bi bi-fork-knife"></i> MENÚ</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/vistas/reservaciones.jsp"><i class="bi bi-calendar-check"></i> RESERVACIONES</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/vistas/order.jsp"><i class="bi bi-bag-plus"></i> PEDIDOS</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/vistas/carrito.jsp"><i class="bi bi-cart"></i> Carrito</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<%= request.getContextPath()%>/vistas/readme.jsp"><i class="bi bi-info-circle-fill"></i> Acerca de</a>
                </li>
            </ul>
            
            <!-- LOGIN y usuario a la derecha -->
<div class="d-flex align-items-center">
                <ul class="navbar-nav">
                    <% if (usuario != null) { %>
                        <li class="nav-item text-white me-3">
                            <i class="bi bi-person-circle"></i> 
                            <%= (nombreUsuario != null ? nombreUsuario : usuario.split("@")[0].toUpperCase()) %>
                        </li>
                        <li class="nav-item">
                            <form action="<%= request.getContextPath() %>/LogoutServlet" method="post" class="d-inline">
                                <button type="submit" class="btn btn-outline-light btn-sm">
                                    <i class="bi bi-box-arrow-right"></i> Cerrar sesión
                                </button>
                            </form>
                        </li>
                    <% } else { %>
                        <li class="nav-item">
                            <a class="nav-link" href="<%= request.getContextPath()%>/vistas/login.jsp">
                                <i class="bi bi-box-arrow-in-right"></i> LOGIN
                            </a>
                        </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </div>
</nav>

<!-- AOS JS -->
<script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
