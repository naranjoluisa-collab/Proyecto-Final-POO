const API = 'http://127.0.0.1:8000/api/v1';

// ── NAVIGATION ──────────────────────────────────────────────
function showSection(name, linkEl) {
  ['home', 'plataformas', 'juegos', 'equipos'].forEach(s => {
    const el = document.getElementById('section-' + s);
    if (el) el.style.display = s === name ? 'block' : 'none';
  });

  document.querySelectorAll('.nav-links a').forEach(a => a.classList.remove('active'));
  if (linkEl) linkEl.classList.add('active');

  if (name === 'plataformas') loadPlataformas();
  if (name === 'juegos')      loadJuegos();
  if (name === 'equipos')     loadEquipos();
}

// ── TOAST ────────────────────────────────────────────────────
function showToast(msg, isError = false) {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.className = 'toast' + (isError ? ' error' : '');
  t.classList.add('show');
  setTimeout(() => t.classList.remove('show'), 3000);
}

// ── MODAL ────────────────────────────────────────────────────
async function openModal(type, data = null) {
  if (type === 'plataforma') {
    document.getElementById('plataforma-id').value     = data ? data.id : '';
    document.getElementById('plataforma-nombre').value = data ? data.nombre : '';
    document.getElementById('plataforma-marca').value  = data ? data.marca : '';
    document.getElementById('modal-plataforma-title').textContent = data ? 'Editar Plataforma' : 'Nueva Plataforma';
  }

  if (type === 'juego') {
    document.getElementById('juego-id').value        = data ? data.id : '';
    document.getElementById('juego-nombre').value    = data ? data.nombre : '';
    document.getElementById('juego-estudio').value   = data ? data.estudio_desarrollador : '';
    document.getElementById('juego-esrb').value      = data ? data.calificacion_esrb : '';
    document.getElementById('juego-tipo').value      = data ? data.tipo_juego : 'Digital';
    document.getElementById('juego-jugadores').value = data ? data.num_jugadores : '';
    document.getElementById('juego-stock').value     = data ? data.stock : '';
    document.getElementById('modal-juego-title').textContent = data ? 'Editar Juego' : 'Nuevo Juego';
  }

  if (type === 'equipo') {
    await fillJuegoSelect(data ? data.juego : null);
    
    document.getElementById('equipo-id').value     = data ? data.id : '';
    document.getElementById('equipo-nombre').value = data ? data.nombre : '';
    document.getElementById('equipo-horas').value  = data ? data.horas_juego : '';
    document.getElementById('modal-equipo-title').textContent = data ? 'Editar Equipo' : 'Nuevo Equipo';
  }

  document.getElementById('modal-' + type).classList.add('open');
}

async function fillJuegoSelect(selectedId = null) {
  const select = document.getElementById('equipo-juego');
  try {
    const data = await apiFetch(`${API}/juegos/`);
    const juegos = getItems(data);
    
    select.innerHTML = '<option value="">-- Seleccione un Juego --</option>';
    juegos.forEach(j => {
      const option = document.createElement('option');
      option.value = j.id;
      option.textContent = j.nombre;
      if (selectedId && j.id == selectedId) option.selected = true;
      select.appendChild(option);
    });
  } catch (e) {
    select.innerHTML = '<option value="">Error al cargar juegos</option>';
  }
}

function closeModal(type) {
  document.getElementById('modal-' + type).classList.remove('open');
}

// ── API HELPER ───────────────────────────────────────────────
async function apiFetch(url, method = 'GET', body = null) {
  const opts = {
    method,
    headers: { 'Content-Type': 'application/json' },
  };
  if (body) opts.body = JSON.stringify(body);
  const res = await fetch(url, opts);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  if (method === 'DELETE') return null;
  return res.json();
}

function getItems(data) {
  return Array.isArray(data) ? data : (data.results || []);
}

function updateStat(id, val) {
  const el = document.getElementById(id);
  if (el) el.textContent = String(val).padStart(2, '0');
}

// ── PLATAFORMAS ──────────────────────────────────────────────
async function loadPlataformas() {
  const grid = document.getElementById('plataformas-grid');
  grid.innerHTML = '<div class="loading">Cargando datos...<div class="loading-bar"></div></div>';
  try {
    const data  = await apiFetch(`${API}/plataformas/`);
    const items = getItems(data);
    updateStat('stat-plataformas', items.length);
    if (!items.length) {
      grid.innerHTML = '<div class="empty-msg">// Sin registros</div>';
      return;
    }
    grid.innerHTML = items.map(p => `
      <div class="card purple-card fade-in">
        <span class="card-tag tag-purple">Plataforma</span>
        <h3>${p.nombre}</h3>
        <p class="card-meta">${p.marca}</p>
        <div class="card-footer">
          <div style="display:flex;gap:8px;">
            <button class="card-btn" onclick='openModal("plataforma",${JSON.stringify(p)})'>Editar</button>
            <button class="btn-delete" onclick="deletePlataforma(${p.id})">Eliminar</button>
          </div>
          <span class="status-badge status-online">
            <span class="status-dot"></span>Activa
          </span>
        </div>
      </div>
    `).join('');
  } catch (e) {
    grid.innerHTML = `<div class="error-msg">// Error al conectar con la API<br>${e.message}</div>`;
  }
}

async function savePlataforma() {
  const id     = document.getElementById('plataforma-id').value;
  const nombre = document.getElementById('plataforma-nombre').value.trim();
  const marca  = document.getElementById('plataforma-marca').value.trim();

  if (!nombre || !marca) { showToast('Completa todos los campos', true); return; }

  try {
    if (id) {
      await apiFetch(`${API}/plataformas/${id}/`, 'PUT', { nombre, marca });
      showToast('Plataforma actualizada');
    } else {
      await apiFetch(`${API}/plataformas/`, 'POST', { nombre, marca });
      showToast('Plataforma creada');
    }
    closeModal('plataforma');
    loadPlataformas();
  } catch (e) {
    showToast('Error al guardar', true);
  }
}

async function deletePlataforma(id) {
  if (!confirm('¿Eliminar esta plataforma?')) return;
  try {
    await apiFetch(`${API}/plataformas/${id}/`, 'DELETE');
    showToast('Plataforma eliminada');
    loadPlataformas();
  } catch (e) {
    showToast('Error al eliminar', true);
  }
}

// ── JUEGOS ───────────────────────────────────────────────────
async function loadJuegos() {
  const grid = document.getElementById('juegos-grid');
  grid.innerHTML = '<div class="loading">Cargando datos...<div class="loading-bar"></div></div>';
  try {
    const data  = await apiFetch(`${API}/juegos/`);
    const items = getItems(data);
    updateStat('stat-juegos', items.length);
    if (!items.length) {
      grid.innerHTML = '<div class="empty-msg">// Sin registros</div>';
      return;
    }
    grid.innerHTML = items.map(j => `
      <div class="card blue-card fade-in">
        <span class="card-tag tag-blue">Juego</span>
        <h3>${j.nombre}</h3>
        <p class="card-meta">${j.estudio_desarrollador} &nbsp;·&nbsp; ${j.tipo_juego}</p>
        <p class="card-meta" style="margin-top:-10px;font-size:12px;">
          ESRB: ${j.calificacion_esrb} &nbsp;·&nbsp; ${j.num_jugadores} jugadores &nbsp;·&nbsp; Stock: ${j.stock}
        </p>
        <div class="card-footer">
          <div style="display:flex;gap:8px;">
            <button class="card-btn" onclick='openModal("juego",${JSON.stringify(j)})'>Editar</button>
            <button class="btn-delete" onclick="deleteJuego(${j.id})">Eliminar</button>
          </div>
          <span class="status-badge status-online">
            <span class="status-dot"></span>Activo
          </span>
        </div>
      </div>
    `).join('');
  } catch (e) {
    grid.innerHTML = `<div class="error-msg">// Error al conectar con la API<br>${e.message}</div>`;
  }
}

async function saveJuego() {
  const id   = document.getElementById('juego-id').value;
  const body = {
    nombre:                document.getElementById('juego-nombre').value.trim(),
    estudio_desarrollador: document.getElementById('juego-estudio').value.trim(),
    calificacion_esrb:     document.getElementById('juego-esrb').value.trim(),
    tipo_juego:            document.getElementById('juego-tipo').value,
    num_jugadores:         parseInt(document.getElementById('juego-jugadores').value) || 1,
    stock:                 parseInt(document.getElementById('juego-stock').value) || 0,
  };

  if (!body.nombre || !body.estudio_desarrollador) {
    showToast('Completa los campos requeridos', true);
    return;
  }

  try {
    if (id) {
      await apiFetch(`${API}/juegos/${id}/`, 'PUT', body);
      showToast('Juego actualizado');
    } else {
      await apiFetch(`${API}/juegos/`, 'POST', body);
      showToast('Juego creado');
    }
    closeModal('juego');
    loadJuegos();
  } catch (e) {
    showToast('Error al guardar', true);
  }
}

async function deleteJuego(id) {
  if (!confirm('¿Eliminar este juego?')) return;
  try {
    await apiFetch(`${API}/juegos/${id}/`, 'DELETE');
    showToast('Juego eliminado');
    loadJuegos();
  } catch (e) {
    showToast('Error al eliminar', true);
  }
}

// ── EQUIPOS ──────────────────────────────────────────────────
async function loadEquipos() {
  const grid = document.getElementById('equipos-grid');
  grid.innerHTML = '<div class="loading">Cargando datos...<div class="loading-bar"></div></div>';
  try {
    const data  = await apiFetch(`${API}/equipos/`);
    const items = getItems(data);
    updateStat('stat-equipos', items.length);
    if (!items.length) {
      grid.innerHTML = '<div class="empty-msg">// Sin registros</div>';
      return;
    }

    grid.innerHTML = items.map(e => {
      // Convertir el texto del nivel (ej. "Súper Experto") a formato de clase CSS (ej. "nivel-super-experto")
      const nivelClase = e.nivel_texto.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/\s+/g, '-');
      
      return `
        <div class="card mix-card fade-in">
          <span class="card-tag tag-mix">Equipo</span>
          <h3>${e.nombre}</h3>
          <p class="card-meta">
              <strong>Juego:</strong> ${e.nombre_juego || 'Sin asignar'}<br>
              <strong>Horas:</strong> ${e.horas_juego} hrs
          </p>
          <div class="card-footer">
            <div style="display:flex;gap:8px;">
              <button class="card-btn" onclick='openModal("equipo",${JSON.stringify(e)})'>Editar</button>
              <button class="btn-delete" onclick="deleteEquipo(${e.id})">Eliminar</button>
            </div>
            <span class="status-badge nivel-${nivelClase}">
              ${e.nivel_texto}
            </span>
          </div>
        </div>
      `;
    }).join('');
  } catch (e) {
    grid.innerHTML = `<div class="error-msg">// Error al conectar con la API<br>${e.message}</div>`;
  }
}

async function saveEquipo() {
  const id   = document.getElementById('equipo-id').value;
  const body = {
    nombre:      document.getElementById('equipo-nombre').value.trim(),
    juego:       parseInt(document.getElementById('equipo-juego').value) || null,
    horas_juego: parseFloat(document.getElementById('equipo-horas').value) || 0,
    nivel:       0, // El nivel texto lo calcula el backend basado en horas
  };

  if (!body.nombre || !body.juego) {
    showToast('Completa los campos requeridos', true);
    return;
  }

  try {
    if (id) {
      await apiFetch(`${API}/equipos/${id}/`, 'PUT', body);
      showToast('Equipo actualizado');
    } else {
      await apiFetch(`${API}/equipos/`, 'POST', body);
      showToast('Equipo creado');
    }
    closeModal('equipo');
    loadEquipos();
  } catch (e) {
    showToast('Error al guardar', true);
  }
}

async function deleteEquipo(id) {
  if (!confirm('¿Eliminar este equipo?')) return;
  try {
    await apiFetch(`${API}/equipos/${id}/`, 'DELETE');
    showToast('Equipo eliminado');
    loadEquipos();
  } catch (e) {
    showToast('Error al eliminar', true);
  }
}

// ── INIT ─────────────────────────────────────────────────────
async function initStats() {
  try {
    const [p, j, e] = await Promise.all([
      apiFetch(`${API}/plataformas/`),
      apiFetch(`${API}/juegos/`),
      apiFetch(`${API}/equipos/`),
    ]);
    updateStat('stat-plataformas', getItems(p).length);
    updateStat('stat-juegos',       getItems(j).length);
    updateStat('stat-equipos',      getItems(e).length);
  } catch (_) {}
}

initStats();