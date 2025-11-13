// ========== CARGA DE NAVBAR ==========
function loadNavbar() {
    // Detectar ruta según ubicación del archivo
    let navbarPath;

    if (window.location.pathname.endsWith('index.jsp') || window.location.pathname.endsWith('/')) {
        navbarPath = `${contextPath}/vistas/navbar.jsp`;
    } else {
        navbarPath = `${contextPath}/vistas/navbar.jsp`;
    }

    fetch(navbarPath)
        .then(response => response.text())
        .then(data => {
            document.getElementById('navbar-placeholder').innerHTML = data;
            setTimeout(handleUserSession, 500);
        })
        .catch(error => console.error('Error al cargar la navbar:', error));
}


// ========== MODAL DE CONFIRMACIÓN DE LOGOUT ==========
function createLogoutModal() {
    if (document.getElementById('logoutModal')) return;
    
    const modalHTML = `
        <div class="modal fade" id="logoutModal" tabindex="-1" aria-labelledby="logoutModalLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="logoutModalLabel">
                            <i class="bi bi-box-arrow-right"></i> Cerrar sesión
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        ¿Estás seguro que deseas cerrar sesión?
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                            <i class="bi bi-x-circle"></i> Cancelar
                        </button>
                        <button type="button" class="btn btn-danger" id="confirmLogoutBtn">
                            <i class="bi bi-check-circle"></i> Sí, cerrar sesión
                        </button>
                    </div>
                </div>
            </div>
        </div>
    `;
    
    document.body.insertAdjacentHTML('beforeend', modalHTML);
}

// ========== MANEJO DE SESIÓN DE USUARIO ==========
function handleUserSession() {
    const isLoggedIn = sessionStorage.getItem('isLoggedIn') === 'true';
    const userEmail = sessionStorage.getItem('username');
    
    const welcomeButton = document.getElementById('welcomeLoginButton');
    const userIconContainer = document.getElementById('userIconContainer');
    const loginLink = document.getElementById('loginLink');
    
    if (isLoggedIn && userEmail) {
        // Extraer y formatear nombre del usuario
        const username = userEmail.split('@')[0];
        const displayName = username.charAt(0).toUpperCase() + username.slice(1);
        
        // Ocultar elementos de login
        if (loginLink) loginLink.style.display = 'none';
        
        if (welcomeButton) {
            welcomeButton.style.setProperty('display', 'none', 'important');
            welcomeButton.style.visibility = 'hidden';
            welcomeButton.style.opacity = '0';
        }
        
        // Mostrar información del usuario
        if (userIconContainer) {
            userIconContainer.innerHTML = `
                <div class="d-flex align-items-center">
                    <span class="text-light me-3">
                        <i class="bi bi-person-circle"></i> ${displayName}
                    </span>
                    <button class="btn btn-outline-light btn-sm" id="logoutBtn">
                        <i class="bi bi-box-arrow-right"></i> Cerrar sesión
                    </button>
                </div>
            `;
            
            createLogoutModal();
            setupLogoutButton();
        }
    } else {
        // Usuario no logueado - mostrar botón de bienvenida
        if (welcomeButton) {
            welcomeButton.style.removeProperty('display');
            welcomeButton.style.visibility = 'visible';
            welcomeButton.style.opacity = '1';
        }
    }
}

// ========== CONFIGURACIÓN DEL BOTÓN DE LOGOUT ==========
function setupLogoutButton() {
    const logoutBtn = document.getElementById('logoutBtn');
    if (!logoutBtn) return;
    
    logoutBtn.addEventListener('click', function(e) {
        e.preventDefault();
        
        const modalElement = document.getElementById('logoutModal');
        const logoutModal = new bootstrap.Modal(modalElement);
        logoutModal.show();
        
        // Configurar botón de confirmación
        const confirmLogoutBtn = document.getElementById('confirmLogoutBtn');
        const newConfirmBtn = confirmLogoutBtn.cloneNode(true);
        confirmLogoutBtn.parentNode.replaceChild(newConfirmBtn, confirmLogoutBtn);
        
        newConfirmBtn.addEventListener('click', function() {
            sessionStorage.clear();
            logoutModal.hide();
            
            setTimeout(() => {
                if (window.location.pathname.includes('vistas/')) {
                    window.location.href = '../index.jsp';
                } else {
                    location.reload();
                }
            }, 300);
        });
    });
}

// ========== INICIALIZACIÓN ==========
document.addEventListener('DOMContentLoaded', loadNavbar);