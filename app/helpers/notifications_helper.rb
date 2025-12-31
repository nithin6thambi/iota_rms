module NotificationsHelper
  def toast_color(notification)
    {
      "success" => "bg-success text-white",
      "danger"  => "bg-danger text-white",
      "warning" => "bg-warning text-dark",
      "info"    => "bg-info text-dark",
      "primary" => "bg-primary text-white",
      "secondary" => "bg-secondary text-white",
      "dark" => "bg-dark text-white"
    }[notification.notif_type] || "bg-dark text-white"
  end
end

