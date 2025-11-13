const MENU = [
  { id:'e1', cat:'entradas', name:'Bruschetta clásica', desc:'Tomate, albahaca y aceite de oliva', price:3.50, img:'https://www.stephiecooks.com/wp-content/uploads/2014/08/tomato-bruschetta-on-platter-hero-500x500.jpg' },
  { id:'e2', cat:'entradas', name:'Sopa de tomate', desc:'Cremosa y con hierbas', price:2.90, img:'https://images.ctfassets.net/naglem4vigsd/6mkgrF6srRtoq1CuD3jNxZ/b5db66f0453aa907bc5c11b17d453a36/creamy-tomato-soup-en-us?fm=webp&w=1920' },
  { id:'p1', cat:'platos', name:'Pasta al pesto', desc:'Pasta fresca con pesto casero', price:7.90, img:'https://content-cocina.lecturas.com/medio/2023/01/19/espaguetis-al-pesto-de-rucula_abac5a17_1280x720.jpg' },
  { id:'p2', cat:'platos', name:'Burger ahumada', desc:'Cheddar y cebolla caramelizada', price:8.50, img:'https://png.pngtree.com/thumb_back/fh260/background/20241026/pngtree-two-burgers-with-smoke-coming-out-of-them-sizzling-delight-smoky-image_16458088.jpg' },
  { id:'b1', cat:'bebidas', name:'Limonada de hierbabuena', desc:'Refrescante', price:2.00, img:'https://cdn7.kiwilimon.com/articuloimagen/30479/28971.jpg' },
  { id:'b2', cat:'bebidas', name:'Café americano', desc:'Tostado medio', price:1.50, img:'https://elsumario.com/wp-content/uploads/2022/09/americano.jpg' },
  { id:'d1', cat:'postres', name:'Cheesecake', desc:'Con coulis de frutos rojos', price:3.80, img:'https://www.splenda.com/wp-content/themes/bistrotheme/assets/recipe-images/strawberry-topped-cheesecake.jpg' },
  { id:'d2', cat:'postres', name:'Brownie', desc:'Chocolate intenso', price:3.20, img:'https://www.generalmillsindiabfs.in/wp-content/uploads/2021/04/Oreo-Brownie.jpg' }
];

// USAR EL contextPath DEFINIDO EN EL JSP
const SERVLET_URL = contextPath + '/OrderServlet';

const state = { 
  cart: [], 
  method:'delivery', 
  deliveryFee: 1.50,
  formValidated: false 
};

function formatMoney(n){ return `$${n.toFixed(2)}`; }

// ========== FUNCIONES DE CARRITO CON SERVLET ==========
function saveCart() {
  const params = new URLSearchParams();
  params.append('accion', 'guardarCarrito');
  params.append('carrito', JSON.stringify(state.cart));
  
  fetch(SERVLET_URL, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: params.toString()
  }).catch(err => console.error('Error guardando carrito:', err));
}

function loadCart() {
  console.log('loadCart() llamado');
  fetch(SERVLET_URL + '?accion=obtenerCarrito')
    .then(response => {
      console.log('Response status:', response.status);
      return response.json();
    })
    .then(data => {
      console.log('Carrito recibido del servlet:', data);
      state.cart = data || [];
      renderCart();
      updateCartBadge();
    })
    .catch(err => {
      console.error('Error cargando carrito:', err);
      state.cart = [];
      renderCart();
      updateCartBadge();
    });
}

function validateFormFields(){
  const form = document.getElementById('order-form');
  if(!form) return false;
  const data = new FormData(form);
  const name = (data.get('name') || '').trim();
  const phone = (data.get('phone') || '').trim();
  const address = (data.get('address') || '').trim();
  if(!name || !phone) return false;
  if(state.method === 'delivery' && !address) return false;
  return true;
}

function updateAddButtons(){
  const el = document.getElementById('menu-list');
  if(!el) return;
  el.querySelectorAll('.item .btn').forEach(btn=>{
    btn.disabled = !state.formValidated;
    btn.style.opacity = state.formValidated ? '1' : '.6';
    btn.style.cursor = state.formValidated ? 'pointer' : 'not-allowed';
    btn.title = state.formValidated ? '' : 'Completa y envía tus datos para habilitar';
  });
}

function cartItemCount(){
  return (state.cart || []).reduce((sum, i)=> sum + (i.qty||0), 0);
}

function updateCartBadge(){
  const badge = document.getElementById('cart-count');
  if(!badge) return;
  const n = cartItemCount();
  badge.textContent = n;
  badge.style.display = n > 0 ? 'inline-flex' : 'none';
}

function renderMenu(list){
  const el = document.getElementById('menu-list'); if(!el) return;
  el.innerHTML = '';
  list.forEach(item => {
    const wrap = document.createElement('div'); wrap.className='item';
    wrap.innerHTML = `
      <img src="${item.img}" alt="${item.name}">
      <div>
        <h3>${item.name}</h3>
        <div class="desc">${item.desc}</div>
        <div class="price">${formatMoney(item.price)}</div>
      </div>
      <div>
        <div class="qty">
          <button type="button" aria-label="menos">−</button>
          <input type="number" min="1" value="1">
          <button type="button" aria-label="más">+</button>
        </div>
        <button class="btn" style="margin-top:6px">Agregar</button>
      </div>`;
    const [minus, input, plus] = wrap.querySelectorAll('.qty > *');
    minus.addEventListener('click', ()=>{ input.value = Math.max(1, (parseInt(input.value)||1) - 1); });
    plus.addEventListener('click', ()=>{ input.value = (parseInt(input.value)||1) + 1; });
    wrap.querySelector('.btn').addEventListener('click', ()=> addToCart(item, parseInt(input.value)||1));
    el.appendChild(wrap);
  });
  updateAddButtons();
}

function addToCart(item, qty){
  if(!state.formValidated){
    if(validateFormFields()){
      alert('Envía el formulario para habilitar el menú.');
    }else{
      alert('Completa nombre y teléfono (y dirección si es envío) antes de agregar.');
    }
    return;
  }

  const found = state.cart.find(i => i.id === item.id);
  if(found){ 
    found.qty += qty; 
  } else { 
    state.cart.push({ ...item, qty }); 
  }
  saveCart();      
  renderCart();    
  updateCartBadge();
  
  Swal.fire({
    icon: 'success',
    title: 'Agregado!',
    text: 'El producto se agregó al carrito',
    showConfirmButton: false,
    timer: 1200
  });
}

function removeFromCart(id){ 
  state.cart = state.cart.filter(i => i.id !== id); 
  saveCart();
  renderCart();
  updateCartBadge();
}

function changeQty(id, delta){
  const it = state.cart.find(i => i.id === id); if(!it) return;
  it.qty = Math.max(1, it.qty + delta); 
  saveCart();
  renderCart();
  updateCartBadge();
}

function renderCart(){
  console.log('renderCart() llamado, items:', state.cart.length);
  saveCart(); 
  const container = document.getElementById('cart-items'); 
  if(!container) {
    console.log('No se encontró #cart-items');
    return;
  }
  
  container.classList.remove('empty'); 
  container.innerHTML='';
  
  if(state.cart.length === 0){ 
    container.classList.add('empty'); 
    container.innerHTML = '<p class="muted">Aún no has agregado nada.</p>'; 
  }
  else{
    state.cart.forEach(it => {
      const row = document.createElement('div'); row.className = 'cart-row';
      row.innerHTML = `
        <div><strong>${it.name}</strong><div class="muted">${formatMoney(it.price)}</div></div>
        <div class="qty">
          <button type="button" aria-label="menos">−</button>
          <input type="number" min="1" value="${it.qty}">
          <button type="button" aria-label="más">+</button>
        </div>
        <div><strong>${formatMoney(it.price * it.qty)}</strong></div>
        <button class="remove" aria-label="Quitar">✕</button>`;
      const [minus, input, plus] = row.querySelectorAll('.qty > *');
      minus.addEventListener('click', ()=> changeQty(it.id, -1));
      plus.addEventListener('click', ()=> changeQty(it.id, +1));
      input.addEventListener('change', ()=>{ 
        const n = Math.max(1, parseInt(input.value)||1); 
        it.qty = n; 
        saveCart(); 
        renderCart(); 
        updateCartBadge();
      });
      row.querySelector('.remove').addEventListener('click', ()=> removeFromCart(it.id));
      container.appendChild(row);
    });
  }
  const subtotal = state.cart.reduce((s,i)=> s + i.price*i.qty, 0);
  const subtotalEl = document.getElementById('subtotal');
  const deliveryEl = document.getElementById('delivery');
  const totalEl = document.getElementById('total');
  if(subtotalEl) subtotalEl.textContent = formatMoney(subtotal);
  const deliveryRow = document.querySelector('.delivery-fee');
  const delivery = (state.method === 'delivery' && state.cart.length) ? state.deliveryFee : 0;
  if(deliveryRow){ 
    if(state.method === 'delivery'){ deliveryRow.classList.remove('hidden'); } 
    else { deliveryRow.classList.add('hidden'); } 
  }
  if(deliveryEl) deliveryEl.textContent = formatMoney(delivery);
  if(totalEl) totalEl.textContent = formatMoney(subtotal + delivery);
}

function filterMenu(){
  const q = document.getElementById('search')?.value.toLowerCase() || '';
  const cat = document.getElementById('category')?.value || 'all';
  let res = MENU.filter(i => i.name.toLowerCase().includes(q) || i.desc.toLowerCase().includes(q));
  if(cat !== 'all') res = res.filter(i => i.cat === cat);
  renderMenu(res);
}

function setupMethodToggle(){
  const radios = document.querySelectorAll('input[name="method"]');
  if(!radios.length) return;
  const deliveryOnly = document.querySelector('.delivery-only');
  const pickupOnly = document.querySelector('.pickup-only');
  radios.forEach(r => r.addEventListener('change', ()=>{
    state.method = document.querySelector('input[name="method"]:checked').value;
    if(state.method === 'delivery'){
      if(deliveryOnly){ deliveryOnly.hidden = false; pickupOnly.hidden = true; deliveryOnly.querySelector('input[name="address"]').required = true; }
    }else{
      if(deliveryOnly){ deliveryOnly.hidden = true; pickupOnly.hidden = false; deliveryOnly.querySelector('input[name="address"]').required = false; }
    }
    renderCart();
    state.formValidated = validateFormFields();
    updateAddButtons();
  }));
}

function setupMenu(){
  const search = document.getElementById('search');
  const category = document.getElementById('category');
  if(search) search.addEventListener('input', filterMenu);
  if(category) category.addEventListener('change', filterMenu);
  renderMenu(MENU);
}

function setupCartActions(){ 
  const clearBtn = document.getElementById('clear-cart');
  if(clearBtn) clearBtn.addEventListener('click', ()=>{ 
    state.cart = []; 
    saveCart(); 
    renderCart(); 
    updateCartBadge();
  }); 
}

// ========== HISTORIAL CON SERVLET ==========
function saveOrderToHistory(order){
  const params = new URLSearchParams();
  params.append('accion', 'confirmarPedido');
  params.append('pedido', JSON.stringify(order));
  
  fetch(SERVLET_URL, {
    method: 'POST',
    headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
    body: params.toString()
  })
  .then(response => response.json())
  .then(data => {
    if(data.error) {
      console.error('Error guardando pedido:', data.error);
    } else {
      renderOrderHistory();
    }
  })
  .catch(err => console.error('Error:', err));
}

function renderOrderHistory() {
  const box = document.getElementById('order-history');
  if (!box) return;

  fetch(SERVLET_URL + '?accion=obtenerHistorial')
    .then(response => response.json())
    .then(history => {
      if (history.length === 0) {
        box.innerHTML = '<p class="muted">No tienes pedidos anteriores.</p>';
        return;
      }

      let html = `
        <table class="table table-striped table-bordered">
          <thead class="table-dark">
            <tr>
              <th style="color: black;">Fecha</th>
              <th style="color: black;">Método</th>
              <th style="color: black;">Platillos</th>
              <th style="color: black;">Total</th>
              <th style="color: black;">Acciones</th>
            </tr>
          </thead>
          <tbody>
      `;

      history.slice().reverse().forEach((order, indexReverso) => {
        const index = history.length - 1 - indexReverso;
        const itemsList = order.items.map(it => `${it.qty}× ${it.name}`).join('<br>');

        html += `
          <tr>
            <td>${order.date}</td>
            <td>${order.method.toUpperCase()}</td>
            <td>${itemsList}</td>
            <td><strong>${formatMoney(order.totals.total)}</strong></td>
            <td>
              <button class="btn btn-sm btn-danger" onclick="deleteOrder(${index})">
                <i class="bi bi-trash"></i> Eliminar
              </button>
            </td>
          </tr>
        `;
      });

      html += `</tbody></table>`;
      box.innerHTML = html;
    })
    .catch(err => {
      console.error('Error cargando historial:', err);
      box.innerHTML = '<p class="text-danger">Error al cargar el historial</p>';
    });
}

function deleteOrder(index) {
  Swal.fire({
    title: '¿Eliminar pedido?',
    text: 'Esta acción no se puede deshacer.',
    icon: 'warning',
    showCancelButton: true,
    confirmButtonText: 'Sí, eliminar',
    cancelButtonText: 'Cancelar',
  }).then(result => {
    if (result.isConfirmed) {
      const params = new URLSearchParams();
      params.append('accion', 'eliminarPedido');
      params.append('index', index);

      fetch(SERVLET_URL, {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
      })
      .then(response => response.json())
      .then(data => {
        if (data.success) {
          renderOrderHistory();
          Swal.fire('Eliminado', 'El pedido fue eliminado correctamente.', 'success');
        } else {
          Swal.fire('Error', data.error || 'No se pudo eliminar', 'error');
        }
      })
      .catch(err => {
        console.error('Error:', err);
        Swal.fire('Error', 'Error al eliminar el pedido', 'error');
      });
    }
  });
}

function setupFormSubmit(){
  const form = document.getElementById('order-form');
  if(!form) return;

  form.addEventListener('input', ()=>{
    state.formValidated = validateFormFields();
    updateAddButtons();
  });

  form.addEventListener('submit', (e)=>{
    e.preventDefault();
    if(!validateFormFields()){
      alert('Completa nombre y teléfono, y la dirección si es envío.');
      return;
    }

    state.formValidated = true;
    updateAddButtons();

    Swal.fire({
      icon: 'success',
      title: 'Datos confirmados',
      text: 'Ya puedes agregar productos al carrito',
      showConfirmButton: false,
      timer: 1500
    });
  });
}

function setupHamburger(){
  const hamb = document.getElementById('hamb'); 
  const menu = document.getElementById('menu'); 
  if(!hamb || !menu) return;
  const mq = window.matchMedia('(max-width:960px)');
  const apply = ()=>{
    if(mq.matches){
      menu.style.display = menu.classList.contains('open') ? 'flex' : 'none';
      menu.style.flexDirection = 'column';
      menu.style.position='absolute';
      menu.style.top='60px';
      menu.style.right='20px';
      menu.style.background='#fff';
      menu.style.padding='10px';
      menu.style.border='1px solid #00000022';
      menu.style.borderRadius='12px';
    }else{
      menu.style.display='flex';
      menu.style.position='static';
      menu.style.flexDirection='row';
      menu.classList.remove('open');
    }
  };
  apply(); 
  window.addEventListener('resize', apply);
  hamb.addEventListener('click', ()=>{ menu.classList.toggle('open'); apply(); });
}

function setupPayCart(){
  const payBtn = document.getElementById('pay-cart');
  if(payBtn){
    payBtn.addEventListener('click', ()=>{
      if(state.cart.length === 0){
        alert('Tu carrito está vacío.');
        return;
      }
      const subtotal = state.cart.reduce((s,i)=> s + i.price*i.qty, 0);
      const delivery = (state.method === 'delivery' ? state.deliveryFee : 0);
      const total = subtotal + delivery;

      const order = {
        date: new Date().toLocaleString(),
        method: state.method,
        items: state.cart.map(i => ({ id:i.id, name:i.name, qty:i.qty, price:i.price })),
        totals: { subtotal, delivery, total }
      };
      
      saveOrderToHistory(order);

      Swal.fire({
        icon: 'success',
        title: 'Pago realizado',
        text: 'Tu pedido se ha confirmado correctamente',
        showConfirmButton: false,
        timer: 1500
      });
      
      state.cart = [];
      saveCart();
      renderCart();
      updateCartBadge();
    });
  }
}

// ========== INICIALIZACIÓN PARA ORDER.JSP ==========
// SOLO se ejecuta si estamos en order.jsp
document.addEventListener('DOMContentLoaded', ()=>{
  console.log('order.js DOMContentLoaded');
  
  // Verificar si estamos en order.jsp
  const isOrderPage = document.getElementById('order-form') !== null;
  
  if (isOrderPage) {
    console.log('Inicializando order.jsp');
    loadCart();
    setupMethodToggle(); 
    setupMenu(); 
    setupCartActions(); 
    setupFormSubmit(); 
    setupHamburger(); 
    setupPayCart();
    renderCart(); 
    filterMenu();
    renderOrderHistory(); 

    state.formValidated = validateFormFields();
    updateAddButtons();
  }
});