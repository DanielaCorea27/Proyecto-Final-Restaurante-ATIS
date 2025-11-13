// carrito.js - Script específico para la página del carrito

// Inicializar cuando el DOM esté listo
document.addEventListener('DOMContentLoaded', () => {
  console.log('Cargando carrito.jsp...');
  console.log('contextPath:', contextPath);
  
  // Cargar el carrito desde el servlet
  loadCart();
  
  // Configurar acciones del carrito
  setupCartActions();
  
  // Configurar botón de pago
  setupPayCart();
  
  // Configurar hamburguesa si existe
  setupHamburger();
});