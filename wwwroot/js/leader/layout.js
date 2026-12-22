const sidebar = document.getElementById('sidebar');
const overlay = document.getElementById('sidebar-overlay');
const openBtn = document.getElementById('sidebar-toggle');
const closeBtn = document.getElementById('sidebar-close');

if (sidebar && overlay && openBtn && closeBtn) {

    const openSidebar = () => {
        sidebar.classList.add('show');
        overlay.classList.add('show');
        document.body.classList.add('sidebar-open');
    };

    const closeSidebar = () => {
        sidebar.classList.remove('show');
        overlay.classList.remove('show');
        document.body.classList.remove('sidebar-open');
    };

    openBtn.addEventListener('click', openSidebar);
    closeBtn.addEventListener('click', closeSidebar);
    overlay.addEventListener('click', closeSidebar);

    document.addEventListener('keydown', (e) => {
        if (e.key === 'Escape' && sidebar.classList.contains('show')) {
            closeSidebar();
        }
    });
}

const logo = document.getElementById('sidebar-logo');
if (logo instanceof HTMLImageElement) {
    const useFallback = () => {
        logo.src = 'https://ui-avatars.com/api/?name=SYM&background=4a6cf7&color=fff&size=36';
    };
    logo.addEventListener('error', useFallback, { once: true });
    if (logo.complete && logo.naturalWidth === 0) useFallback();
}

/**
 * @param {string} message
 * @param {boolean} success
 */
function showToast(message, success) {
    let container = document.querySelector('.toast-container');
    if (!container) {
        container = document.createElement('div');
        container.className = 'toast-container position-fixed top-0 end-0 p-3';
        document.body.appendChild(container);
    }

    const delay = 9000;
    const toastEl = document.createElement('div');
    toastEl.className = `toast app-toast align-items-center border-0 ${success ? 'toast-success' : 'toast-danger'}`;
    toastEl.setAttribute('role', 'alert');
    toastEl.setAttribute('aria-live', 'assertive');
    toastEl.setAttribute('aria-atomic', 'true');
    toastEl.setAttribute('data-bs-delay', String(delay));

    const icon = success ? 'bi-check-circle-fill' : 'bi-x-circle-fill';

    toastEl.innerHTML = `
        <div class="toast-body-wrapper">
            <i class="bi ${icon} toast-icon"></i>
            <div class="toast-text"></div>
            <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
        </div>
        <div class="toast-progress" style="animation-duration: ${delay}ms;"></div>`;

    const text = toastEl.querySelector('.toast-text');
    if (text) text.textContent = message;

    container.appendChild(toastEl);

    const { Toast } = /** @type {any} */ (window).bootstrap;
    new Toast(toastEl).show();

    toastEl.addEventListener('hidden.bs.toast', () => toastEl.remove());
}