
////////////////////////////////////////////////////
// RAILS TURBO & STIMULUS
////////////////////////////////////////////////////
import "@hotwired/turbo-rails"
// Global jQuery (makes $ and jQuery available)
import "add_jquery"

// Bootstrap (bundle includes Popper)
import "bootstrap"

// jQuery plugins you already use
import "jquery-easing"

////////////////////////////////////////////////////
// SNEAT FREE – CORE FILES
////////////////////////////////////////////////////
import "sneat/perfect-scrollbar"
// import "sneat/extended-perfect-scrollbar"
import "sneat/helpers"
import "sneat/config"
import "sneat/menu"
import "sneat/main"

////////////////////////////////////////////////////
// SNEAT – UI COMPONENTS
////////////////////////////////////////////////////
// import "sneat/ui-modals"
import "sneat/ui-popover"
import "sneat/ui-toasts"

////////////////////////////////////////////////////
// SNEAT – FORMS
////////////////////////////////////////////////////
// import "sneat/form-basic-inputs"

////////////////////////////////////////////////////
// SNEAT – PAGES
////////////////////////////////////////////////////
import "sneat/pages-account-settings-account"

////////////////////////////////////////////////////
// SNEAT – CHARTS & DASHBOARD
////////////////////////////////////////////////////
import "sneat/apexcharts"
import "sneat/dashboards-analytics"

////////////////////////////////////////////////////
// SNEAT – UTILITIES
////////////////////////////////////////////////////
import "sneat/highlight"
import "sneat/masonry"

import "controllers"

////////////////////////////////////////////////////
// SAFETY: Fix collapse for Turbo navigation
////////////////////////////////////////////////////
import "notification_read"


document.addEventListener("turbo:load", () => {
  if (typeof $.fn?.collapse === "function") {
    $(".collapse").collapse("hide")
  } else {
    console.warn("Bootstrap collapse not ready")
  }
})

if ("serviceWorker" in navigator) {
  navigator.serviceWorker.register("/service-worker.js");
}


let deferredPrompt;

function isInStandaloneMode() {
  return (
    window.matchMedia("(display-mode: standalone)").matches ||
    window.navigator.standalone === true ||
    document.referrer.includes("android-app://")
  );
}

document.addEventListener("turbo:load", () => {
  const btn = document.getElementById("pwa-install-btn");

  if (!btn) return;

  // If already installed → NEVER show button
  if (isInStandaloneMode()) {
    btn.remove(); // or btn.style.display = "none";
    return;
  }

  // Listen for install prompt trigger
  window.addEventListener("beforeinstallprompt", (e) => {
    e.preventDefault();
    deferredPrompt = e;
    btn.style.display = "block";
  });

  // Button click → install
  btn.addEventListener("click", async () => {
    btn.style.display = "none";

    if (!deferredPrompt) return;

    deferredPrompt.prompt();
    await deferredPrompt.userChoice;
    deferredPrompt = null;
  });
});
