// Toggle menú móvil accesible
const hamb = document.getElementById('hamb');
const menu = document.getElementById('menu');
if (hamb && menu) {
  const mq = window.matchMedia('(max-width:960px)');
  const apply = () => {
    if (mq.matches) {
      menu.style.display = menu.classList.contains('open') ? 'flex' : 'none';
      menu.style.flexDirection = 'column';
      menu.style.position = 'absolute';
      menu.style.top = '60px';
      menu.style.right = '20px';
      menu.style.background = '#fff';
      menu.style.padding = '10px';
      menu.style.border = '1px solid #00000022';
      menu.style.borderRadius = '12px';
    } else {
      menu.style.display = 'flex';
      menu.style.position = 'static';
      menu.style.flexDirection = 'row';
      menu.classList.remove('open');
    }
  };
  apply();
  window.addEventListener('resize', apply);
  hamb.addEventListener('click', () => {
    menu.classList.toggle('open');
    apply();
  });
}

// Demo: manejo del form de reservas
const formReserva = document.getElementById('form-reserva');
if (formReserva) {
  formReserva.addEventListener('submit', (e) => {
    e.preventDefault();
    alert('¡Reserva enviada! (demo)');
    formReserva.reset();
  });
}

// ========== COMENTARIOS CON SERVLET Y MODALES ==========
document.addEventListener("DOMContentLoaded", () => {
  const listaComentarios = document.getElementById("listaComentarios");
  const form = document.getElementById("formComentario");
  const btnNuevo = document.getElementById("btnNuevoComentario");
  const btnCancelar = document.getElementById("btnCancelar");
  const inputNombre = document.getElementById("nombre");
  const inputComentario = document.getElementById("comentario");
  
  // Modales
  const modalConfirmacion = document.getElementById("modalConfirmacion");
  const btnConfirmarModal = document.getElementById("btnConfirmar");
  const btnCerrarModal = document.getElementById("btnCerrar");
  
  const modalExito = document.getElementById("modalExito");
  const mensajeExito = document.getElementById("mensajeExito");
  const btnCerrarExito = document.getElementById("btnCerrarExito");
  
  const modalError = document.getElementById("modalError");
  const mensajeError = document.getElementById("mensajeError");
  const btnCerrarError = document.getElementById("btnCerrarError");

  let comentarios = [];
  let editandoId = null;
  let eliminarId = null;

  // Cargar comentarios al iniciar
  cargarComentarios();

  // ===== FUNCIONES DE MODALES =====
  function mostrarModalExito(mensaje) {
    mensajeExito.textContent = mensaje;
    modalExito.style.display = "flex";
  }

  function cerrarModalExito() {
    modalExito.style.display = "none";
  }

  function mostrarModalError(mensaje) {
    mensajeError.textContent = mensaje;
    modalError.style.display = "flex";
  }

  function cerrarModalError() {
    modalError.style.display = "none";
  }

  function mostrarModalConfirmacion() {
    modalConfirmacion.style.display = "flex";
  }

  function cerrarModalConfirmacion() {
    modalConfirmacion.style.display = "none";
    eliminarId = null;
  }

  // Eventos para cerrar modales
  btnCerrarExito.addEventListener("click", cerrarModalExito);
  btnCerrarError.addEventListener("click", cerrarModalError);
  btnCerrarModal.addEventListener("click", cerrarModalConfirmacion);

  // Cerrar modales al hacer clic fuera
  window.addEventListener("click", (e) => {
    if (e.target === modalExito) cerrarModalExito();
    if (e.target === modalError) cerrarModalError();
    if (e.target === modalConfirmacion) cerrarModalConfirmacion();
  });

  // ===== FUNCIONES DE COMENTARIOS =====
  function cargarComentarios() {
    fetch('ComentarioServlet')
      .then(response => {
        if (!response.ok) {
          throw new Error('Error al cargar comentarios');
        }
        return response.json();
      })
      .then(data => {
        comentarios = data;
        mostrarComentarios();
      })
      .catch(error => {
        console.error('Error:', error);
        mostrarModalError('No se pudieron cargar los comentarios');
      });
  }

  // Mostrar formulario para agregar comentario
  btnNuevo.addEventListener("click", () => {
    form.style.display = "block";
    btnNuevo.style.display = "none";
    editandoId = null;
    form.reset();
    inputNombre.focus();
  });

  // Cancelar formulario
  btnCancelar.addEventListener("click", () => {
    form.reset();
    form.style.display = "none";
    btnNuevo.style.display = "inline-block";
    editandoId = null;
  });

  // Guardar o editar comentario
  form.addEventListener("submit", (e) => {
    e.preventDefault();
    const nombre = inputNombre.value.trim();
    const texto = inputComentario.value.trim();

    if (!nombre || !texto) {
      mostrarModalError('Por favor, completa todos los campos');
      return;
    }

    const params = new URLSearchParams();
    params.append('nombre', nombre);
    params.append('texto', texto);

    if (editandoId !== null) {
      params.append('accion', 'editar');
      params.append('id', editandoId);
    } else {
      params.append('accion', 'agregar');
    }

    fetch('ComentarioServlet', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded'
      },
      body: params.toString()
    })
      .then(response => {
        if (!response.ok) {
          return response.json().then(err => {
            throw new Error(err.error || 'Error al guardar');
          });
        }
        return response.json();
      })
      .then(data => {
        if (data.error) {
          mostrarModalError(data.error);
        } else {
          form.reset();
          form.style.display = "none";
          btnNuevo.style.display = "inline-block";
          const mensaje = editandoId !== null 
            ? '¡Comentario editado exitosamente!' 
            : '¡Comentario agregado exitosamente!';
          mostrarModalExito(mensaje);
          editandoId = null;
          cargarComentarios();
        }
      })
      .catch(error => {
        console.error('Error:', error);
        mostrarModalError(error.message || 'Error al guardar el comentario');
      });
  });

  // Mostrar comentarios en pantalla
  function mostrarComentarios() {
    listaComentarios.innerHTML = "";

    if (comentarios.length === 0) {
      listaComentarios.innerHTML =
        "<p class='text-muted'>No hay comentarios aún.</p>";
      return;
    }

    comentarios.forEach((c) => {
      const blockquote = document.createElement("blockquote");
      blockquote.classList.add("quote");
      blockquote.innerHTML = `
        <strong>"${c.texto}"</strong>
        <p>— ${c.nombre}</p>
        <div class="mt-2">
          <button class="btn btn-secondary btnEditar" 
            style="background-color: #6B0F1A; border: 2px solid #6B0F1A;" 
            data-id="${c.id}">Editar</button>
          <button class="btn btn-secondary btnEliminar" 
            data-id="${c.id}">Eliminar</button>
        </div>
      `;
      listaComentarios.appendChild(blockquote);
    });

    // Editar comentario
    document.querySelectorAll(".btnEditar").forEach((btn) => {
      btn.addEventListener("click", (e) => {
        const id = Number(e.target.dataset.id);
        const comentario = comentarios.find((c) => c.id === id);
        if (comentario) {
          inputNombre.value = comentario.nombre;
          inputComentario.value = comentario.texto;
          editandoId = id;
          form.style.display = "block";
          btnNuevo.style.display = "none";
          inputNombre.focus();
        }
      });
    });

    // Eliminar con modal
    document.querySelectorAll(".btnEliminar").forEach((btn) => {
      btn.addEventListener("click", (e) => {
        eliminarId = Number(e.target.dataset.id);
        mostrarModalConfirmacion();
      });
    });
  }

  // Confirmar eliminación
  btnConfirmarModal.addEventListener("click", () => {
    if (eliminarId === null) return;

    const params = new URLSearchParams();
    params.append('accion', 'eliminar');
    params.append('id', eliminarId);

    fetch('ComentarioServlet', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded'
      },
      body: params.toString()
    })
      .then(response => {
        if (!response.ok) {
          return response.json().then(err => {
            throw new Error(err.error || 'Error al eliminar');
          });
        }
        return response.json();
      })
      .then(data => {
        // Verificar si hay error O si la operación fue exitosa
        if (data.error) {
          cerrarModalConfirmacion();
          mostrarModalError(data.error);
        } else if (data.success) {
          cerrarModalConfirmacion();
          mostrarModalExito('¡Comentario eliminado exitosamente!');
          cargarComentarios();
        }
      })
      .catch(error => {
        console.error('Error:', error);
        cerrarModalConfirmacion();
        mostrarModalError(error.message || 'Error al eliminar el comentario');
      });
  });
});