// Función para cargar la barra de navegación
function loadFooter() {
    fetch(`${contextPath}/vistas/footer.jsp`)
        .then(response => response.text())
        .then(data => {
            document.getElementById('footer-placeholder').innerHTML = data;
        })
        .catch(error => console.error('Error al cargar la navbar:', error));
}

// Cargar la navbar cuando el DOM esté listo
document.addEventListener('DOMContentLoaded', loadFooter);