// ===== E-LEARNING FST — MAIN JS =====
const API_BASE = '/api/v1';

// Auth helpers
const Auth = {
  getToken: () => localStorage.getItem('jwt_token'),
  getUser: () => JSON.parse(localStorage.getItem('user_info') || 'null'),
  isLoggedIn: () => !!localStorage.getItem('jwt_token'),
  getRole: () => { const u = Auth.getUser(); return u ? u.role : null; },
  logout: () => {
    localStorage.removeItem('jwt_token');
    localStorage.removeItem('user_info');
    window.location.href = '/login';
  },
  saveSession: (data) => {
    localStorage.setItem('jwt_token', data.token);
    localStorage.setItem('user_info', JSON.stringify({
      id: data.id, email: data.email,
      firstName: data.firstName, lastName: data.lastName, role: data.role
    }));
  },
  requireAuth: (role) => {
    if (!Auth.isLoggedIn()) { window.location.href = '/login'; return false; }
    if (role && Auth.getRole() !== role) { window.location.href = '/'; return false; }
    return true;
  }
};

// HTTP helpers
const Http = {
  headers: (withAuth = true) => {
    const h = { 'Content-Type': 'application/json' };
    if (withAuth && Auth.getToken()) h['Authorization'] = 'Bearer ' + Auth.getToken();
    return h;
  },
  get: async (url) => {
    const r = await fetch(API_BASE + url, { headers: Http.headers() });
    if (!r.ok) throw new Error(await r.text());
    return r.json();
  },
  post: async (url, body, withAuth = true) => {
    const r = await fetch(API_BASE + url, {
      method: 'POST', headers: Http.headers(withAuth), body: JSON.stringify(body)
    });
    if (!r.ok) { const e = await r.json(); throw new Error(e.message || 'Erreur'); }
    return r.json();
  },
  put: async (url, body) => {
    const r = await fetch(API_BASE + url, {
      method: 'PUT', headers: Http.headers(), body: JSON.stringify(body)
    });
    if (!r.ok) throw new Error(await r.text());
    return r.json();
  },
  del: async (url) => {
    const r = await fetch(API_BASE + url, { method: 'DELETE', headers: Http.headers() });
    if (!r.ok) throw new Error(await r.text());
    return r.ok;
  },
  postForm: async (url, formData) => {
    const h = {};
    if (Auth.getToken()) h['Authorization'] = 'Bearer ' + Auth.getToken();
    const r = await fetch(API_BASE + url, { method: 'POST', headers: h, body: formData });
    if (!r.ok) throw new Error(await r.text());
    return r.json();
  }
};

// UI helpers
const UI = {
  toast: (msg, type = 'success') => {
    const container = document.getElementById('toast-container') || (() => {
      const c = document.createElement('div');
      c.id = 'toast-container';
      c.className = 'toast-container position-fixed top-0 end-0 p-3';
      c.style.zIndex = '9999';
      document.body.appendChild(c);
      return c;
    })();
    const id = 'toast-' + Date.now();
    const icons = { success: 'bi-check-circle-fill', danger: 'bi-x-circle-fill', warning: 'bi-exclamation-triangle-fill', info: 'bi-info-circle-fill' };
    container.innerHTML += `<div id="${id}" class="toast align-items-center text-bg-${type} border-0 show" role="alert">
      <div class="d-flex"><div class="toast-body"><i class="bi ${icons[type] || icons.info} me-2"></i>${msg}</div>
      <button type="button" class="btn-close btn-close-white me-2 m-auto" onclick="document.getElementById('${id}').remove()"></button></div></div>`;
    setTimeout(() => { const t = document.getElementById(id); if (t) t.remove(); }, 4000);
  },
  loading: (show) => {
    let o = document.getElementById('loading-overlay');
    if (show) {
      if (!o) {
        o = document.createElement('div');
        o.id = 'loading-overlay';
        o.className = 'spinner-overlay';
        o.innerHTML = '<div class="spinner-border text-primary" style="width:3rem;height:3rem"></div>';
        document.body.appendChild(o);
      }
    } else { if (o) o.remove(); }
  },
  initNavbar: () => {
    const user = Auth.getUser();
    const navUser = document.getElementById('nav-user-area');
    if (!navUser) return;
    if (user) {
      const initials = (user.firstName[0] + user.lastName[0]).toUpperCase();
      const dashPath = user.role === 'INSTRUCTOR' ? '/formateur/dashboard' :
                       user.role === 'ADMIN' ? '/admin/dashboard' : '/apprenant/dashboard';
      navUser.innerHTML = `<div class="dropdown">
        <a class="d-flex align-items-center gap-2 text-decoration-none dropdown-toggle" href="#" data-bs-toggle="dropdown">
          <div class="avatar">${initials}</div>
          <span class="d-none d-md-inline fw-600">${user.firstName}</span>
        </a>
        <ul class="dropdown-menu dropdown-menu-end shadow">
          <li><h6 class="dropdown-header">${user.firstName} ${user.lastName}</h6></li>
          <li><span class="dropdown-item-text text-muted small">${user.email}</span></li>
          <li><hr class="dropdown-divider"></li>
          <li><a class="dropdown-item" href="${dashPath}"><i class="bi bi-speedometer2 me-2"></i>Mon espace</a></li>
          <li><a class="dropdown-item text-danger" href="#" onclick="Auth.logout()"><i class="bi bi-box-arrow-right me-2"></i>Déconnexion</a></li>
        </ul></div>`;
    } else {
      navUser.innerHTML = `<a href="/login" class="btn btn-outline-primary btn-sm me-2">Connexion</a>
        <a href="/register" class="btn btn-primary btn-sm">S'inscrire</a>`;
    }
  },
  initSidebar: (activeLink) => {
    document.querySelectorAll('.sidebar-link').forEach(l => {
      if (l.getAttribute('href') === activeLink || l.getAttribute('data-active') === activeLink) {
        l.classList.add('active');
      }
    });
    const user = Auth.getUser();
    const sideUser = document.getElementById('sidebar-user');
    if (sideUser && user) {
      sideUser.innerHTML = `<div class="d-flex align-items-center gap-2 px-3 py-2 text-white">
        <div class="avatar">${user.firstName[0]}${user.lastName[0]}</div>
        <div><div class="fw-600 small">${user.firstName} ${user.lastName}</div>
        <div style="font-size:.7rem;color:var(--primary-light)">${user.role}</div></div></div>`;
    }
  }
};

// Format helpers
const fmt = {
  date: (d) => d ? new Date(d).toLocaleDateString('fr-FR') : '-',
  level: (l) => ({ BEGINNER:'Débutant', INTERMEDIATE:'Intermédiaire', ADVANCED:'Avancé',
                   DEBUTANT:'Débutant', INTERMEDIAIRE:'Intermédiaire', AVANCE:'Avancé' })[l] || l,
  duration: (h) => h ? `${h}h` : '-',
  price: (p) => p ? `${p} TND` : 'Gratuit'
};

// Course card renderer
function renderCourseCard(c, enrolled = false) {
  const icon = ['📚','🎓','💡','🔬','🖥️','🎨','📊','🔐'][Math.floor(Math.random()*8)];
  return `<div class="col-md-6 col-lg-4 mb-4">
    <div class="course-card">
      <div class="course-card-img-placeholder">${icon}</div>
      <div class="card-body p-3">
        <div class="d-flex align-items-center gap-2 mb-2">
          <span class="level-badge level-${c.level || 'BEGINNER'}">${fmt.level(c.level)}</span>
          ${c.category ? `<span class="badge-cat">${c.category}</span>` : ''}
        </div>
        <h6 class="fw-700 mb-1" style="line-height:1.3">${c.title}</h6>
        <p class="text-muted small mb-2" style="display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden">${c.description || ''}</p>
        <div class="d-flex justify-content-between align-items-center small text-muted mb-3">
          <span><i class="bi bi-person me-1"></i>${c.instructorName || 'Formateur'}</span>
          <span><i class="bi bi-clock me-1"></i>${fmt.duration(c.durationHours)}</span>
        </div>
        <div class="d-flex justify-content-between align-items-center">
          <span class="fw-700 text-primary">${fmt.price(c.price)}</span>
          <a href="/course/${c.id}" class="btn btn-primary btn-sm">${enrolled ? 'Continuer' : 'Voir plus'}</a>
        </div>
      </div>
    </div></div>`;
}
