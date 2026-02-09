// Main JavaScript for INSPIRE Landing Page

// Detect current language from URL path
function detectLanguage() {
    const path = window.location.pathname;
    if (path.includes('/sr')) return 'sr';
    if (path.includes('/hr')) return 'hr';
    if (path.includes('/ba')) return 'ba';
    return 'en';
}

// Apply translations to the page
function applyTranslations(lang) {
    const elements = document.querySelectorAll('[data-i18n]');
    elements.forEach(element => {
        const key = element.getAttribute('data-i18n');
        const translation = translations[lang][key];
        if (translation) {
            element.innerHTML = translation;
        }
    });

    // Update language selector
    const langSelect = document.getElementById('lang-select');
    if (langSelect) {
        langSelect.value = lang;
    }
}

// Switch language and redirect to appropriate subdomain/path
function switchLanguage(lang) {
    const currentPath = window.location.pathname;
    const baseUrl = window.location.origin;

    // Remove any existing language path
    let cleanPath = currentPath.replace(/\/(sr|hr|ba)/, '');

    // Construct new URL
    let newUrl;
    if (lang === 'en') {
        newUrl = baseUrl + cleanPath;
    } else {
        newUrl = baseUrl + '/' + lang + cleanPath;
    }

    window.location.href = newUrl;
}

// Initialize on page load
document.addEventListener('DOMContentLoaded', function() {
    const currentLang = detectLanguage();
    applyTranslations(currentLang);

    // Store current language in localStorage for persistence
    localStorage.setItem('preferredLanguage', currentLang);
});

// Smooth scroll for anchor links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Make switchLanguage available globally
window.switchLanguage = switchLanguage;
