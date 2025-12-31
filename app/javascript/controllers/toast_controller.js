import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["item"]

  connect() {
    this.itemTargets.forEach(toast => this.onAppear(toast))
  }

  itemTargetConnected(toast) {
    this.onAppear(toast)
  }

  onAppear(toast) {
    if (toast.dataset.toastSound === "true") {
      this.playSound()
    }

    setTimeout(() => this.hide(toast), 4000)
  }

  close(event) {
    this.hide(event.target.closest(".toast"))
  }

  hide(toast) {
    toast.classList.remove("show")
    toast.classList.add("fade")
    setTimeout(() => toast.remove(), 250)
  }

  playSound() {
    const audio = new Audio("/sounds/notification.mp3")
    audio.volume = 0.6
    audio.play().catch(() => {}) // avoid autoplay errors
  }
}
