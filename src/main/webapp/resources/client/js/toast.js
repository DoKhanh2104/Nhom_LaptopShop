class Toast {
    constructor() {
        this.container = null;
        this.init();
    }

    init() {
        if (!document.getElementById('toast-container')) {
            this.container = document.createElement('div');
            this.container.id = 'toast-container';
            this.container.className = 'toast-container';
            document.body.appendChild(this.container);
        } else {
            this.container = document.getElementById('toast-container');
        }
    }

    show(title, message, type = 'success', duration = 3000) {
        const toast = document.createElement('div');
        toast.className = `toast ${type}`;

        const icon = type === 'success' ? '✓' : '✕';
        const iconColor = type === 'success' ? '#28a745' : '#dc3545';

        toast.innerHTML = `
            <div class="toast-icon" style="color: ${iconColor};">${icon}</div>
            <div class="toast-content">
                <p class="toast-title">${title}</p>
                <p class="toast-message">${message}</p>
            </div>
        `;

        this.container.appendChild(toast);

        setTimeout(() => {
            toast.classList.add('removing');
            setTimeout(() => toast.remove(), 300);
        }, duration);
    }

    success(title, message = '', duration = 3000) {
        this.show(title, message, 'success', duration);
    }

    error(title, message = '', duration = 3000) {
        this.show(title, message, 'error', duration);
    }
}

const toast = new Toast();
