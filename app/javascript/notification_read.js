window.markNotificationRead = function(id) {
  fetch(`/notifications/${id}/mark_read`, {
    method: "POST",
    headers: {
      "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
      "Content-Type": "application/json"
    }
  });
};
