document.addEventListener('DOMContentLoaded', () => {
  const buttons = document.querySelectorAll('.filter-btn');
  const items = document.querySelectorAll('.menu-item');

  // Funcionalidad de flip individual
  items.forEach(card => {
    const btnDetails = card.querySelector('.btn-details');
    const btnBack = card.querySelector('.btn-back');

    btnDetails.addEventListener('click', e => {
      e.stopPropagation();
      card.classList.add('flipped');
    });

    btnBack.addEventListener('click', e => {
      e.stopPropagation();
      card.classList.remove('flipped');
    });
  });

  // Filtrado por categoría
  buttons.forEach(btn => {
    btn.addEventListener('click', () => {
      const filter = btn.dataset.filter;

      // Alerta para sopas
      if (filter === 'sopas') {
        Swal.fire({
          title: '¡Próximamente!',
          text: 'Tendremos sopas. Por el momento nos disculpamos.',
          icon: 'info',
          timer: 1700,
          timerProgressBar: true,
          showConfirmButton: false,
          confirmButtonColor: '#6b0f1a'
        });
      }

      // Marcar botón activo
      buttons.forEach(b => b.classList.remove('active'));
      btn.classList.add('active');

      // Mostrar/ocultar tarjetas sin afectar el flip
      items.forEach(item => {
        if (filter === 'all' || item.dataset.category.includes(filter)) {
          item.style.display = 'block';
        } else {
          item.style.display = 'none';
        }
      });
    });
  });
});
