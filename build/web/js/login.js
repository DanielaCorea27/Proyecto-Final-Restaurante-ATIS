function toggleForm() {
    const container = document.getElementById('loginContainer');
    const welcomeContent = document.getElementById('welcomeContent');

    if (container.classList.contains('toggle')) {
        container.classList.remove('toggle');
        welcomeContent.innerHTML = `
                    <img src="${contextPath}/imagenes/logo.png" width="120" height="120" alt="Logo">
                    <h3>¡Bienvenido!</h3>
                    <p>Ingrese sus datos para disfrutar de la mejor experiencia gastronómica</p>
                    <button class="btn-custom" onclick="toggleForm()">Registrarse</button>
                `;
    } else {
        container.classList.add('toggle');
        welcomeContent.innerHTML = `
                    <img src="${contextPath}/imagenes/logo.png" width="120" height="120" alt="Logo">
                    <h3>¡Hola de nuevo!</h3>
                    <p>Inicie sesión para acceder a su mesa virtual</p>
                    <button class="btn-custom" onclick="toggleForm()">Iniciar Sesión</button>
                `;
    }
}