<%-- 
    Document   : login
    Created on : 11-04-2025, 06:19:40 PM
    Author     : danie
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Restaurante - Login</title>

        <!-- ========== FUENTES ========== -->
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;600;700&display=swap" rel="stylesheet">

        <!-- ========== BOOTSTRAP CSS ========== -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

        <!-- ========== BOOTSTRAP ICONS ========== -->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

        <!-- ========== CSS PERSONALIZADO ========== -->
        <link rel="stylesheet" href="<%= request.getContextPath()%>/css/login.css">

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: "Montserrat", sans-serif;
            }

            .toast-container {
                position: fixed;
                top: 20px;
                right: 20px;
                z-index: 9999;
            }

            /* === MODAL PERSONALIZADO (mejorado) === */
            .custom-modal {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0, 0, 0, 0.7);
                display: none;
                justify-content: center;
                align-items: center;
                z-index: 10000;
                backdrop-filter: blur(3px);
            }

            .modal-content-custom {
                background: linear-gradient(145deg, #ffffff, #f7f7f7);
                padding: 30px 25px;
                border-radius: 20px;
                text-align: center;
                width: 360px;
                box-shadow: 0 10px 30px rgba(107, 15, 26, 0.3);
                animation: fadeIn 0.35s ease-out;
            }

            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-15px); }
                to { opacity: 1; transform: translateY(0); }
            }

            .modal-content-custom h4 {
                margin-bottom: 10px;
                color: #6B0F1A;
                font-weight: 700;
                font-size: 1.3rem;
            }

            .modal-content-custom p {
                color: #333;
                margin-bottom: 20px;
                font-size: 0.95rem;
            }

            .modal-content-custom button {
                background-color: #6B0F1A;
                border: none;
                color: #fff;
                padding: 10px 25px;
                border-radius: 30px;
                cursor: pointer;
                font-weight: 600;
                letter-spacing: 0.5px;
                transition: all 0.3s ease;
                box-shadow: 0 3px 10px rgba(107, 15, 26, 0.3);
            }

            .modal-content-custom button:hover {
                background-color: #500b13;
                transform: translateY(-2px);
                box-shadow: 0 6px 15px rgba(107, 15, 26, 0.4);
            }
        </style>

    </head>

    <body>
        <!-- ========== NAVBAR ========== -->
        <div id="navbar-placeholder"></div>

        <!-- ========== CONTENEDOR DE NOTIFICACIONES ========== -->
        <div class="toast-container" id="toastContainer"></div>

        <!-- ========== MODAL PERSONALIZADO ========== -->
        <div class="custom-modal" id="customModal">
            <div class="modal-content-custom">
                <h4 id="modalTitle">Mensaje</h4>
                <p id="modalMessage">Contenido del mensaje</p>
                <button id="closeModalBtn">Aceptar</button>
            </div>
        </div>

        <!-- ========== CONTENEDOR DE LOGIN ========== -->
        <div class="login-container" id="loginContainer">
            <!-- Panel de Bienvenida -->
            <div class="welcome-panel">
                <div id="welcomeContent">
                    <img src="<%= request.getContextPath()%>/imagenes/logo.png" width="120" height="120" alt="Logo">
                    <h3>¡Bienvenido!</h3>
                    <p>Ingrese sus datos para disfrutar de la mejor experiencia gastronómica</p>
                    <button class="btn-custom" onclick="toggleForm()">Registrarse</button>
                </div>
            </div>

            <!-- Panel de Formularios -->
            <div class="form-panel">

                <!-- INICIO DE SESIÓN -->
                <div class="form-container sign-in-form">
                    <h2>Iniciar Sesión</h2>
                    <form id="loginForm" action="<%= request.getContextPath()%>/LoginServlet" method="post">
                        <div class="input-group">
                            <i class="bi bi-envelope"></i>
                            <input name="username" id="loginUsername" type="email" placeholder="Correo Electrónico" required>
                        </div>
                        <div class="input-group">
                            <i class="bi bi-lock"></i>
                            <input name="password" id="loginPassword" type="password" placeholder="Contraseña" required>
                        </div>
                        <button type="submit" class="btn-custom">INICIAR SESIÓN</button>
                    </form>
                </div>

                <!-- REGISTRO -->
                <div class="form-container sign-up-form">
                    <h2>Registrarse</h2>
                    <form id="registerForm" action="<%= request.getContextPath()%>/RegistroServlet" method="post">
                        <div class="input-group">
                            <i class="bi bi-person-circle"></i>
                            <input name="nombre" id="regName" placeholder="Nombre Completo" required>
                        </div>
                        <div class="input-group">
                            <i class="bi bi-envelope"></i>
                            <input name="email" id="regUsername" type="email" placeholder="Correo Electrónico" required>
                        </div>
                        <div class="input-group">
                            <i class="bi bi-lock"></i>
                            <input name="password" id="regPassword" type="password" placeholder="Contraseña" required minlength="8"
                                   pattern="^(?=.*[A-Z])(?=.*\d)[A-Za-z\d]{8,}$"
                                   title="Debe tener al menos 8 caracteres, una mayúscula y un número">
                        </div>
                        <button type="submit" class="btn-custom">REGISTRARSE</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- ========== FOOTER ========== -->
        <div id="footer-placeholder"></div>

        <!-- ========== JS LIBRERÍAS ========== -->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

        <script>
                        const contextPath = '<%= request.getContextPath()%>';
        </script>

        <script src="<%= request.getContextPath()%>/js/footer.js"></script>
        <script src="<%= request.getContextPath()%>/js/navbar-loader.js" defer></script>

        <script src="<%= request.getContextPath()%>/js/login.js"></script>

        <!-- ========== LÓGICA ========== -->
        <script>
                        // Guardar el context path en JavaScript para uso global
                        window.contextPath = '<%= request.getContextPath()%>';

                        document.addEventListener("DOMContentLoaded", () => {
                            const modal = document.getElementById("customModal");
                            const modalTitle = document.getElementById("modalTitle");
                            const modalMessage = document.getElementById("modalMessage");
                            const closeModalBtn = document.getElementById("closeModalBtn");

                            closeModalBtn.addEventListener("click", () => {
                                modal.style.display = "none";
                            });

                            // Función para mostrar el modal
                            function showModal(title, message) {
                                modalTitle.textContent = title;
                                modalMessage.textContent = message;
                                modal.style.display = "flex";
                            }

                            // Mostrar mensajes del servidor (error o éxito)
            <%
                String error = (String) request.getAttribute("error");
                String mensaje = (String) request.getAttribute("mensaje");
                if (error != null) {
            %>
                            showModal('Error', '<%= error%>');
            <%
            } else if (mensaje != null) {
            %>
                            showModal('¡Éxito!', '<%= mensaje%>');
                            // Solo cambia de formulario si actualmente estás en modo registro
                            setTimeout(() => {
                                const container = document.getElementById('loginContainer');
                                if (container && container.classList.contains('toggle')) {
                                    toggleForm();
                                }
                            }, 2000);
            <%

    }
            %>
                        });
        </script>
    </body>
</html>