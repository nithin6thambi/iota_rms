'use strict';

let menu, animate;

function initSneatMain() {
  // -------- Initialize menu --------
  let layoutMenuEl = document.querySelectorAll('#layout-menu');

  layoutMenuEl.forEach(function (element) {
    menu = new Menu(element, {
      orientation: 'vertical',
      closeChildren: false
    });

    window.Helpers.scrollToActive((animate = false));
    window.Helpers.mainMenu = menu;
  });

  // -------- Toggler buttons --------
  let menuToggler = document.querySelectorAll('.layout-menu-toggle');
  menuToggler.forEach(item => {
    item.addEventListener('click', menuToggleHandler);
  });

  // -------- Sidebar hover (desktop only) --------
  if (document.getElementById('layout-menu')) {
    initSidebarHover(document.getElementById('layout-menu'));
  }

  // -------- Menu inner shadow on scroll --------
  initMenuShadow();

  // -------- Bootstrap tooltips --------
  initTooltips();

  // -------- Accordions --------
  initAccordions();

  // -------- Helpers --------
  window.Helpers.setAutoUpdate(true);
  window.Helpers.initPasswordToggle();
  window.Helpers.initSpeechToText();

  // -------- Skip collapse control on mobile --------
  if (!window.Helpers.isSmallScreen()) {
    window.Helpers.setCollapsed(true, false);
  }
}

// ============================================================
// TEARDOWN → executed before Turbo caches the page
// ============================================================

function teardownSneatMain() {
  document.body.classList.remove("layout-menu-open", "menu-active", "layout-menu-expanded");

  // Remove all toggler listeners
  document.querySelectorAll('.layout-menu-toggle').forEach(btn => {
    btn.removeEventListener('click', menuToggleHandler);
  });

  // Kill Perfect Scrollbar safely
  let layoutMenu = document.querySelector('#layout-menu');
  if (layoutMenu && layoutMenu._ps && typeof layoutMenu._ps.destroy === 'function') {
    try { layoutMenu._ps.destroy(); } catch (e) {}
  }
}

function menuToggleHandler(e) {
  e.preventDefault();
  window.Helpers.toggleCollapsed();
}

// ============================================================
// Attach to Turbo lifecycle
// ============================================================

document.addEventListener("turbo:load", initSneatMain);
document.addEventListener("turbo:before-cache", teardownSneatMain);

// Also support full page load fallback
document.addEventListener("DOMContentLoaded", initSneatMain);

// ============================================================
// Sub-functions
// ============================================================

function initSidebarHover(elem) {
  let timeout = null;

  elem.onmouseenter = function () {
    timeout = setTimeout(() => {
      if (!Helpers.isSmallScreen()) {
        document.querySelector('.layout-menu-toggle')?.classList.add('d-block');
      }
    }, Helpers.isSmallScreen() ? 0 : 300);
  };

  elem.onmouseleave = function () {
    document.querySelector('.layout-menu-toggle')?.classList.remove('d-block');
    clearTimeout(timeout);
  };
}

function initMenuShadow() {
  let container = document.getElementsByClassName('menu-inner')[0];
  let shadow = document.getElementsByClassName('menu-inner-shadow')[0];

  if (!container || !shadow) return;

  container.addEventListener('ps-scroll-y', function () {
    shadow.style.display = this.querySelector('.ps__thumb-y').offsetTop ? 'block' : 'none';
  });
}

function initTooltips() {
  const elements = [].slice.call(document.querySelectorAll('[data-bs-toggle="tooltip"]'));
  elements.map(function (el) {
    return new bootstrap.Tooltip(el);
  });
}

function initAccordions() {
  const accs = [].slice.call(document.querySelectorAll('.accordion'));

  accs.map(acc => {
    acc.addEventListener('show.bs.collapse', toggleAccActive);
    acc.addEventListener('hide.bs.collapse', toggleAccActive);
  });
}

function toggleAccActive(e) {
  if (e.type == 'show.bs.collapse') {
    e.target.closest('.accordion-item').classList.add('active');
  } else {
    e.target.closest('.accordion-item').classList.remove('active');
  }
}
