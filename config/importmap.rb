# Base App
pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"

# Bootstrap Bundle (includes Popper)
pin "bootstrap", to: "bootstrap.bundle.min.js"

# Global jQuery Setup
pin "jquery"
pin "add_jquery", to: "add_jquery.js", preload: true

# Your existing plugins (SB Admin 2 removed)
pin "jquery-easing", to: "jquery.easing.min.js"

###########################################
# SNEAT FREE JS
###########################################

# Core
pin "sneat/helpers",                 to: "sneat/helpers.js"
pin "sneat/config",                  to: "sneat/config.js"
pin "sneat/perfect-scrollbar",       to: "sneat/perfect-scrollbar.js"
# pin "sneat/extended-perfect-scrollbar", to: "sneat/extended-ui-perfect-scrollbar.js"

pin "sneat/menu",                    to: "sneat/menu.js"
pin "sneat/main",                    to: "sneat/main.js"
# Charts
pin "sneat/apexcharts",              to: "sneat/apexcharts.js"
pin "sneat/dashboards-analytics",    to: "sneat/dashboards-analytics.js"

# UI Components
# pin "sneat/ui-modals",               to: "sneat/ui-modals.js"
pin "sneat/ui-popover",              to: "sneat/ui-popover.js"
pin "sneat/ui-toasts",               to: "sneat/ui-toasts.js"

# Forms
# pin "sneat/form-basic-inputs",       to: "sneat/form-basic-inputs.js"

# Pages
pin "sneat/pages-account-settings-account", to: "sneat/pages-account-settings-account.js"

# Utilities
pin "sneat/highlight",               to: "sneat/highlight.js"
pin "sneat/masonry",                 to: "sneat/masonry.js"
pin "notification_read",             to: "notification_read.js"
pin "pwa_push",             to: "pwa_push.js"


