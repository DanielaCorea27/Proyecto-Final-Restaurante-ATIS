const form = document.getElementById('formReservacion');
const tabla = document.getElementById('tablaReservaciones');
const modalExito = new bootstrap.Modal(document.getElementById('modalExito'));
const mensajeExito = document.getElementById('mensajeExito');
const modalEliminar = new bootstrap.Modal(document.getElementById('modalEliminar'));
const btnConfirmarEliminar = document.getElementById('btnConfirmarEliminar');

// USAR EL contextPath DEFINIDO EN EL JSP
const SERVLET_URL = contextPath + '/ReservacionServlet';

let editIndex = null;
let indexAEliminar = null;
let reservaciones = [];

document.addEventListener('DOMContentLoaded', cargarReservaciones);

// Cargar reservaciones desde el servlet
function cargarReservaciones() {
  fetch(SERVLET_URL)
    .then(response => {
      if (!response.ok) {
        throw new Error('Error al cargar reservaciones');
      }
      return response.json();
    })
    .then(data => {
      reservaciones = data;
      mostrarReservaciones();
    })
    .catch(error => {
      console.error('Error:', error);
      tabla.innerHTML = '<tr><td colspan="7" class="text-center text-danger">Error al cargar reservaciones</td></tr>';
    });
}

// Guardar o actualizar reservación
form.addEventListener('submit', function (e) {
  e.preventDefault();

  const params = new URLSearchParams();
  params.append('nombre', document.getElementById('nombre').value);
  params.append('correo', document.getElementById('correo').value);
  params.append('telefono', document.getElementById('telefono').value);
  params.append('personas', document.getElementById('personas').value);
  params.append('fecha', document.getElementById('fecha').value);
  params.append('hora', document.getElementById('hora').value);

  if (editIndex === null) {
    params.append('accion', 'agregar');
  } else {
    params.append('accion', 'editar');
    params.append('index', editIndex);
  }

  fetch(SERVLET_URL, {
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
        alert('Error: ' + data.error);
      } else {
        if (editIndex === null) {
          mostrarExito('Reservación registrada exitosamente ✅');
        } else {
          mostrarExito('Reservación actualizada correctamente ✏️');
          form.querySelector('button[type="submit"]').textContent = 'Confirmar Reservación';
        }
        editIndex = null;
        form.reset();
        cargarReservaciones();
      }
    })
    .catch(error => {
      console.error('Error:', error);
      alert(error.message || 'Error al guardar la reservación');
    });
});

// Mostrar reservaciones en la tabla
function mostrarReservaciones() {
  tabla.innerHTML = '';

  if (reservaciones.length === 0) {
    tabla.innerHTML = '<tr><td colspan="7" class="text-center text-muted">No hay reservaciones registradas</td></tr>';
    return;
  }

  const hoy = new Date().toISOString().split('T')[0];

  reservaciones.forEach((r, i) => {
    const esPasada = r.fecha < hoy;
    tabla.innerHTML += `
      <tr>
        <td>${r.nombre}</td>
        <td>${r.correo}</td>
        <td>${r.telefono}</td>
        <td>${r.personas}</td>
        <td>${r.fecha}</td>
        <td>${r.hora}</td>
        <td class="text-center">
          ${
            esPasada
              ? '<span class="text-muted">Finalizada</span>'
              : `
              <button class="btn btn-sm btn-warning me-2" onclick="editarReservacion(${i})">
                <i class="bi bi-pencil-square"></i>
              </button>`
          }
          <button class="btn btn-sm btn-danger" onclick="confirmarEliminar(${i})">
            <i class="bi bi-trash"></i>
          </button>
        </td>
      </tr>
    `;
  });
}

// Editar reservación
function editarReservacion(index) {
  const r = reservaciones[index];

  document.getElementById('nombre').value = r.nombre;
  document.getElementById('correo').value = r.correo;
  document.getElementById('telefono').value = r.telefono;
  document.getElementById('personas').value = r.personas;
  document.getElementById('fecha').value = r.fecha;
  document.getElementById('hora').value = r.hora;

  editIndex = index;
  form.querySelector('button[type="submit"]').textContent = 'Actualizar Reservación';
  
  // Scroll hacia el formulario
  form.scrollIntoView({ behavior: 'smooth', block: 'start' });
}

// Confirmar eliminación con modal
function confirmarEliminar(index) {
  indexAEliminar = index;
  modalEliminar.show();
}

// Acción eliminar después de confirmar en modal
btnConfirmarEliminar.addEventListener('click', function () {
  if (indexAEliminar === null) return;

  const params = new URLSearchParams();
  params.append('accion', 'eliminar');
  params.append('index', indexAEliminar);

  fetch(SERVLET_URL, {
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
      if (data.error) {
        alert('Error: ' + data.error);
      } else if (data.success) {
        modalEliminar.hide();
        mostrarExito('Reservación eliminada correctamente 🗑️');
        cargarReservaciones();
      }
    })
    .catch(error => {
      console.error('Error:', error);
      modalEliminar.hide();
      alert(error.message || 'Error al eliminar la reservación');
    });
});

// Mostrar mensaje de éxito
function mostrarExito(mensaje) {
  mensajeExito.textContent = mensaje;
  modalExito.show();
  setTimeout(() => modalExito.hide(), 2000);
}